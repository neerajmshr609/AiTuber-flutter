// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.send.gift.to.firebase.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestSendGiftToFireBaseModel _$RequestSendGiftToFireBaseModelFromJson(
        Map<String, dynamic> json) =>
    RequestSendGiftToFireBaseModel(
      giftId: json['id'] as int?,
      giftImagePath: json['icon_path'] as String?,
      effectPath: json['effect_path'] as String?,
      giftName: json['name'] as String?,
      giftPoint: json['point'] as int?,
      roomGiftId: json['room_gift_id'] as int?,
      createTime: json['created_at'] as String?,
      createId: json['createId'] as int?,
    );

Map<String, dynamic> _$RequestSendGiftToFireBaseModelToJson(
        RequestSendGiftToFireBaseModel instance) =>
    <String, dynamic>{
      'id': instance.giftId,
      'icon_path': instance.giftImagePath,
      'effect_path': instance.effectPath,
      'name': instance.giftName,
      'point': instance.giftPoint,
      'room_gift_id': instance.roomGiftId,
      'created_at': instance.createTime,
      'createId': instance.createId,
    };
