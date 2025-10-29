import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_home/home.repository.dart';

import 'item.schedule.cubit.state.dart';

class ItemScheduleCubit extends Cubit<ItemScheduleCubitState> {
  final HomeRepository homeRepository;
  final LivestreamScheduleModel livestreamScheduleModel;
  late StreamSubscription<LivestreamScheduleModel> _stream;

  ItemScheduleCubit({required this.homeRepository, required this.livestreamScheduleModel})
      : super(ItemScheduleCubitState(status: Status.initial, livestreamScheduleModel: livestreamScheduleModel, roomModel: RoomModel())) {
    setData();
    startStream();
  }
  setData() async {
    if (livestreamScheduleModel.status == LivestreamScheduleStatus.livestreaming) {
      await getRoomModel();
    }
    var livestreamScheduleModelStatus = await homeRepository.getlivestreamScheduleModelStatus(livestreamScheduleModel.id);
    emit(state.copyWith(livestreamScheduleModel: state.livestreamScheduleModel.copyWith(status: livestreamScheduleModelStatus)));
  }

  getRoomModel() async {
    var token = await MySharedPreferences.getToken();
    var roomModel = await homeRepository.getRoomModel(token: token, idRoom: state.livestreamScheduleModel.roomId ?? -1);
    if (!isClosed) {
      emit(state.copyWith(roomModel: roomModel));
    }
  }

  startStream() async {
    _stream = homeRepository.streamLivestreamSchedule(livestreamScheduleModel.id ?? "").listen((event) async {
      if (event.id != null && event.id != "") {
        if (event.status == LivestreamScheduleStatus.livestreaming) {
          await getRoomModel();
        }
        emit(state.copyWith(livestreamScheduleModel: event));
      }
    });
  }

  @override
  Future<void> close() async {
    _stream.cancel();
    super.close();
  }
}
