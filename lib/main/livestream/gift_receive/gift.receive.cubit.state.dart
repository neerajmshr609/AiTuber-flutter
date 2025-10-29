// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class GiftReceiveCubitState extends Equatable {
  final ShowGiftStatus showGiftStatus;
  final GiftFireBaseModel? giftShow;

  const GiftReceiveCubitState({
    this.showGiftStatus = ShowGiftStatus.initial,
    this.giftShow,
  });

  GiftReceiveCubitState copyWith({
    List<GiftFireBaseModel>? lastGift,
    ShowGiftStatus? showGiftStatus,
    GiftFireBaseModel? giftShow,
  }) {
    return GiftReceiveCubitState(
      showGiftStatus: showGiftStatus ?? this.showGiftStatus,
      giftShow: giftShow ?? this.giftShow,
    );
  }

  @override
  List<Object?> get props => [showGiftStatus, giftShow];
}

enum ShowGiftStatus { initial, show, hide }
