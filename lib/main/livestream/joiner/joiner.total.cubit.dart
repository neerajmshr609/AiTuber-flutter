// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

class JoinerTotalCubit extends Cubit<int> {
  final LivestreamRepository _livestreamRepository;
  final IdolModel idol;
  late StreamSubscription<bool> _streamJoiner;

  JoinerTotalCubit(this.idol, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(0) {
    _streamJoiner =
        _livestreamRepository.streamChange(idol).listen((event) async {
      if (!isClosed && event) {
        getTotal();
      }
    });
  }
  @override
  Future<void> close() async {
    _streamJoiner.cancel();
    return super.close();
  }

  void getTotal() async {
    var value = await _livestreamRepository.getJoinerTotal(idol);
    if (!isClosed) {
      emit(value);
    }
  }
}
