// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'gift.firebase.model.g.dart';

@JsonSerializable()
class GiftFireBaseModel {
  final int? giftId;
  final String? giftImagePath;
  @JsonKey(name: 'effectPath')
  final String? effectPath;
  final String? giftName;
  final int? giftPoint;
  final int? roomGiftId;
  final String? createTime;
  final int? createId;

  GiftFireBaseModel({
    this.giftId,
    this.giftImagePath,
    this.effectPath,
    this.giftName,
    this.giftPoint,
    this.roomGiftId,
    this.createTime,
    this.createId,
  });

  GiftFireBaseModel copyWith({
    int? giftId,
    String? giftImagePath,
    String? effectPath,
    String? giftName,
    int? giftPoint,
    int? roomGiftId,
    String? createTime,
    int? createId,
  }) {
    return GiftFireBaseModel(
      giftId: giftId ?? this.giftId,
      giftImagePath: giftImagePath ?? this.giftImagePath,
      giftName: giftName ?? this.giftName,
      effectPath: effectPath ?? this.effectPath,
      giftPoint: giftPoint ?? this.giftPoint,
      roomGiftId: roomGiftId ?? this.roomGiftId,
      createTime: createTime ?? this.createTime,
      createId: createId ?? this.createId,
    );
  }

  factory GiftFireBaseModel.fromJson(Map<String, dynamic> json) =>
      _$GiftFireBaseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftFireBaseModelToJson(this);
}
