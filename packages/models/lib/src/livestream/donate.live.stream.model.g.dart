// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donate.live.stream.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonateLiveStreamModel _$DonateLiveStreamModelFromJson(
        Map<String, dynamic> json) =>
    DonateLiveStreamModel(
      json['name'] as String?,
      json['point'] as int?,
      json['id'] as String?,
      json['createTime'] as String?,
      json['createId'] as String?,
    );

Map<String, dynamic> _$DonateLiveStreamModelToJson(
        DonateLiveStreamModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'point': instance.point,
      'id': instance.id,
      'createTime': instance.createTime,
      'createId': instance.createId,
    };
