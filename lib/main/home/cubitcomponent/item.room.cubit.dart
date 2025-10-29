import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_home/home.repository.dart';

class ItemRoomCubit extends Cubit<bool> {
  final HomeRepository _homeRepository;
  final RoomModel roomModel;
  late StreamSubscription<bool> _streamRoomStatus;

  ItemRoomCubit({required this.roomModel, HomeRepository? homeRepository})
      : _homeRepository = homeRepository ?? HomeRepository(),
        super(roomModel.roomStatus == RoomStatus.open) {
    startStream();
  }
  startStream() async {
    _streamRoomStatus = _homeRepository
        .streamRoomStatus(roomModel.idol.id ?? -1)
        .listen((event) async {
      emit(event);
    });
  }

  @override
  Future<void> close() async {
    _streamRoomStatus.cancel();
    return super.close();
  }
}
