// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift.firebase.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftFireBaseModel _$GiftFireBaseModelFromJson(Map<String, dynamic> json) =>
    GiftFireBaseModel(
      giftId: json['giftId'] as int?,
      giftImagePath: json['giftImagePath'] as String?,
      effectPath: json['effectPath'] as String?,
      giftName: json['giftName'] as String?,
      giftPoint: json['giftPoint'] as int?,
      roomGiftId: json['roomGiftId'] as int?,
      createTime: json['createTime'] as String?,
      createId: json['createId'] as int?,
    );

Map<String, dynamic> _$GiftFireBaseModelToJson(GiftFireBaseModel instance) =>
    <String, dynamic>{
      'giftId': instance.giftId,
      'giftImagePath': instance.giftImagePath,
      'effectPath': instance.effectPath,
      'giftName': instance.giftName,
      'giftPoint': instance.giftPoint,
      'roomGiftId': instance.roomGiftId,
      'createTime': instance.createTime,
      'createId': instance.createId,
    };
