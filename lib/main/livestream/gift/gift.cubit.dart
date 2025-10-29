// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'gift.cubit.state.dart';

class GiftCubit extends Cubit<GiftCubitState> {
  final LivestreamRepository _livestreamRepository;
  final AuthenticationRepository authenticationRepository;
  final RoomModel roomModel;

  GiftCubit(
    this.roomModel, {
    LivestreamRepository? livestreamRepository,
    required this.authenticationRepository,
  })  : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const GiftCubitState(status: GiftStatus.initial)) {
    getlistGiftType();
  }

  getlistGiftType() async {
    emit(state.copyWith(status: GiftStatus.loading));
    var token = await MySharedPreferences.getToken();
    var listGiftType = await _livestreamRepository.getlistGiftType(token);
    emit(state.copyWith(status: GiftStatus.success, listGiftType: listGiftType));
    if (listGiftType.isNotEmpty) {
      emit(state.copyWith(selectedGiftType: listGiftType.first));
      getlistGift(listGiftType.first);
    }
  }

  getlistGift(GiftTypeModel giftTypeModel) async {
    if (isClosed) {
      return;
    }
    emit(state.copyWith(
      status: GiftStatus.loading,
      selectedGiftType: giftTypeModel,
      sendGiftStatus: SendGiftStatus.loading,
    ));
    var token = await MySharedPreferences.getToken();
    emit(state.copyWith(
        listGift: await _livestreamRepository.getlistGift(token, giftTypeModel.id ?? 0),
        userModel: await getUerModel(),
        status: GiftStatus.success,
        sendGiftStatus: SendGiftStatus.initial));
  }

  Future<UserModel?> getUerModel() async {
    return authenticationRepository.currentUser;
  }

  Future<void> giveGift({required GiftLiveStreamModel giftModel}) async {
    var token = await MySharedPreferences.getToken();
    var currentUser = authenticationRepository.currentUser;
    emit(state.copyWith(sendGiftStatus: SendGiftStatus.loading, giftSelected: giftModel));
    bool? responseSendGift = await _livestreamRepository.handleSendGift(
        token: token, idGift: giftModel.id ?? 0, idRoom: roomModel, idUser: currentUser?.id ?? 0);
    if (responseSendGift == true) {
      UserModel? userModel = await authenticationRepository.getUserMoodel(token: token);
      if (userModel != null) {
        authenticationRepository.updateUser(userModel);
        emit(state.copyWith(sendGiftStatus: SendGiftStatus.success));
      } else {
        emit(state.copyWith(sendGiftStatus: SendGiftStatus.error));
      }
    } else if (responseSendGift == false) {
      emit(state.copyWith(sendGiftStatus: SendGiftStatus.notEnoughPoints));
    } else {
      emit(state.copyWith(sendGiftStatus: SendGiftStatus.error));
    }
  }

  // @override
  // Future<void> close() {
  //   _streamGift.cancel();
  //   return super.close();
  // }
}
