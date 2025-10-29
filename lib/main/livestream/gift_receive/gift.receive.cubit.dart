// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'gift.receive.cubit.state.dart';

class GiftReceiveCubit extends Cubit<GiftReceiveCubitState> {
  final LivestreamRepository _livestreamRepository;
  final RoomModel roomModel;
  final timeGiftReceive = 8;
  Timer? timer;
  final List<GiftFireBaseModel> listGift;
  late StreamSubscription<GiftFireBaseModel> streamGift;
  bool isPlayingGift = false;

  GiftReceiveCubit(this.roomModel, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        listGift = [],
        super(const GiftReceiveCubitState()) {
    getStreamGift();
  }

  @override
  Future<void> close() async {
    streamGift.cancel();
    return super.close();
  }

  void getStreamGift() async {
    var lastGift =
        await _livestreamRepository.getLastGift(roomModel.idol.id ?? -1);
    streamGift = _livestreamRepository
        .streamGiftReceive(roomModel.idol, lastGift.roomGiftId)
        .listen((event) {
      if (event.giftId != null) {
        listGift.add(event);
        if (listGift.length == 1 &&
            state.showGiftStatus != ShowGiftStatus.show) {
          handleShowGif();
        }
      }
    });
  }

  void handleShowGif() async {
    if (listGift.isNotEmpty && !isClosed) {
      emit(state.copyWith(
          showGiftStatus: ShowGiftStatus.show, giftShow: listGift.first));
      isPlayingGift = true;
    }
  }

  void playGif() async {
    if (!isClosed && state.showGiftStatus == ShowGiftStatus.show && isPlayingGift) {
      isPlayingGift = false;
      var timeShowGift = listGift.first.getTimeShow;
      await Future.delayed(Duration(seconds: timeShowGift.toInt()));
      emit(state.copyWith(showGiftStatus: ShowGiftStatus.hide));
      listGift.removeAt(0);
      handleShowGif();
    }
  }
}

extension GetTimeShow on GiftFireBaseModel {
  double get getTimeShow {
    switch (giftName) {
      case "Heart":
        return 6;
      case "Baloon":
        return 3;
      case "Congrat":
        return 3;
      case "Mirror":
        return 5;
      case "Rocket":
        return 4;
      case "Firework":
        return 5;
      default:
        return 5;
    }
  }
}
