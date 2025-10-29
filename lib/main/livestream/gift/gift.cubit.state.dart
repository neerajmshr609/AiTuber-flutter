// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

import 'component/gift.tab.dart';

class GiftCubitState extends Equatable {
  final GiftStatus status;
  final List<GiftLiveStreamModel> listGift;
  final List<GiftTypeModel> listGiftType;
  final GiftTypeModel? selectedGiftType;
  final UserModel userModel;
  final SendGiftStatus sendGiftStatus;
  final GiftLiveStreamModel? giftSelected;

  const GiftCubitState({
    this.status = GiftStatus.initial,
    this.listGift = const [],
    this.listGiftType = const [],
    this.selectedGiftType,
    this.userModel = const UserModel(),
    this.sendGiftStatus = SendGiftStatus.initial,
    this.giftSelected,
  });

  GiftCubitState copyWith({
    GiftStatus? status,
    List<GiftLiveStreamModel>? listGift,
    List<GiftTypeModel>? listGiftType,
    GiftTypeModel? selectedGiftType,
    UserModel? userModel,
    SendGiftStatus? sendGiftStatus,
    GiftLiveStreamModel? giftSelected,
    TabGift? typeGift,
  }) {
    return GiftCubitState(
      status: status ?? this.status,
      listGift: listGift ?? this.listGift,
      listGiftType: listGiftType ?? this.listGiftType,
      selectedGiftType: selectedGiftType ?? this.selectedGiftType,
      userModel: userModel ?? this.userModel,
      sendGiftStatus: sendGiftStatus ?? this.sendGiftStatus,
      giftSelected: giftSelected ?? this.giftSelected,
    );
  }

  @override
  List<Object?> get props => [
        status,
        listGift,
        listGift.length,
        userModel,
        sendGiftStatus,
        giftSelected,
        listGiftType,
        selectedGiftType,
      ];
}

enum GiftStatus { initial, loading, success, error }

enum SendGiftStatus { initial, loading, success, notEnoughPoints, error }
