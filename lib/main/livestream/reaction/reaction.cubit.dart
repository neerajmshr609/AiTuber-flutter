// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'reaction.cubit.state.dart';

class ReactionCubit extends Cubit<ReactionCubitState> {
  final LivestreamRepository _livestreamRepository;
  final RoomModel roomModel;
  final timeReaction = 2;
  Timer? timer;
  late StreamSubscription<ReactionLiveStreamModel> _streamReaction;

  ReactionCubit(this.roomModel, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const ReactionCubitState()) {
    getStreamReaction();
  }

  getStreamReaction() async {
    var lastReaction = await _livestreamRepository.getLastReaction(roomModel.idol.id);
    _streamReaction =
        _livestreamRepository.streamReaction(roomModel.idol, lastReaction.id).listen((event) {
      if (event.id == null) return;

      emit(state.copyWith(
          lastReaction: event, status: ReactionStatus.animateReaction));
      if (timer != null) {
        timer!.cancel();
        timer = Timer(Duration(seconds: timeReaction), () {
          emit(state.copyWith(
              lastReaction: null, status: ReactionStatus.initial));
        });
      } else {
        timer = Timer(Duration(seconds: timeReaction), () {
          emit(state.copyWith(
              lastReaction: null, status: ReactionStatus.initial));
        });
      }
    });
  }

  @override
  Future<void> close() {
    _streamReaction.cancel();
    timer?.cancel();
    return super.close();
  }

  void addReaction() async {
    var token = await MySharedPreferences.getToken();
    _livestreamRepository.addReaction(roomModel, token);
  }
}
