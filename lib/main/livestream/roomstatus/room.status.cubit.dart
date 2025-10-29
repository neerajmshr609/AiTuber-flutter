import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main/livestream/roomstatus/room.status.cubit.state.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

class RoomStatusCubit extends Cubit<RoomStatusCubitState> {
  final LivestreamRepository _liveStreamRepository;
  final RoomModel roomModel;
  Timer _timer = Timer(const Duration(), () {});
  late StreamSubscription<bool> _streamRoomStatus;
  bool isCallGetRoomStatus = true;

  RoomStatusCubit({required this.roomModel, LivestreamRepository? livestreamRepository})
      : _liveStreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const RoomStatusCubitState(timeClose: 5)) {
    startStream();
  }
  startStream() async {
    _streamRoomStatus = _liveStreamRepository.streamRoomStatus(roomModel.idol).listen((event) async {
      if (event) {
        emit(state.copyWith(roomStatus: RoomStatus.open, timeClose: 5));
        if (_timer.isActive) {
          _timer.cancel();
        }
      } else {
        emit(state.copyWith(roomStatus: RoomStatus.close, timeClose: 5));
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
          if (state.timeClose > 0) {
            emit(state.copyWith(timeClose: state.timeClose - 1));
          }
        });
      }
    });
  }

  handleOutRoomWhenOpenAppFromBackground() async {
    if (isCallGetRoomStatus) {
      isCallGetRoomStatus = false;
      var roomStatus = await _liveStreamRepository.getRoomStatus(roomModel.idol);
      if (roomStatus) {
        emit(state.copyWith(roomStatus: RoomStatus.open, timeClose: 5));
        _timer.cancel();
      } else {
        emit(state.copyWith(roomStatus: RoomStatus.close, timeClose: 5));
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
          if (state.timeClose > 0) {
            emit(state.copyWith(timeClose: state.timeClose - 1));
          }
        });
      }
    }
  }

  @override
  Future<void> close() async {
    _streamRoomStatus.cancel();
    _timer.cancel();
    return super.close();
  }
}
