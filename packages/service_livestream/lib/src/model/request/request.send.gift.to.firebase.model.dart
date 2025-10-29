// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'request.send.gift.to.firebase.model.g.dart';

@JsonSerializable()
class RequestSendGiftToFireBaseModel {
  @JsonKey(name: 'id')
  final int? giftId;
  @JsonKey(name: 'icon_path')
  final String? giftImagePath;
  @JsonKey(name: 'effect_path')
  final String? effectPath;
  @JsonKey(name: 'name')
  final String? giftName;
  @JsonKey(name: 'point')
  final int? giftPoint;
  @JsonKey(name: 'room_gift_id')
  final int? roomGiftId;
  @JsonKey(name: 'created_at')
  final String? createTime;
  @JsonKey(name: 'createId')
  final int? createId;

  RequestSendGiftToFireBaseModel({
    this.giftId,
    this.giftImagePath,
    this.effectPath,
    this.giftName,
    this.giftPoint,
    this.roomGiftId,
    this.createTime,
    this.createId,
  });

  RequestSendGiftToFireBaseModel copyWith({
    int? giftId,
    String? giftImagePath,
    String? effectPath,
    String? giftName,
    int? giftPoint,
    int? roomGiftId,
    String? createTime,
    int? createId,
  }) {
    return RequestSendGiftToFireBaseModel(
      giftId: giftId ?? this.giftId,
      giftImagePath: giftImagePath ?? this.giftImagePath,
      effectPath: effectPath ?? this.effectPath,
      giftName: giftName ?? this.giftName,
      giftPoint: giftPoint ?? this.giftPoint,
      roomGiftId: roomGiftId ?? this.roomGiftId,
      createTime: createTime ?? this.createTime,
      createId: createId ?? this.createId,
    );
  }

  factory RequestSendGiftToFireBaseModel.fromJson(Map<String, dynamic> json) =>
      _$RequestSendGiftToFireBaseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RequestSendGiftToFireBaseModelToJson(this);

  GiftFireBaseModel convertGiftFireBaseModel() => GiftFireBaseModel(
        giftId: giftId,
        giftImagePath: giftImagePath,
        giftName: giftName,
        giftPoint: giftPoint,
        roomGiftId: roomGiftId,
        createTime: createTime,
        createId: createId,
        effectPath: effectPath,
      );
}
