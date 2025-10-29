// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joiner.live.stream.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinerLiveStreamModel _$JoinerLiveStreamModelFromJson(
        Map<String, dynamic> json) =>
    JoinerLiveStreamModel(
      json['avatarPath'] as String?,
      json['name'] as String?,
      json['id'] as int?,
      json['createTime'] as String?,
      json['createId'] as int?,
    );

Map<String, dynamic> _$JoinerLiveStreamModelToJson(
        JoinerLiveStreamModel instance) =>
    <String, dynamic>{
      'avatarPath': instance.avarPath,
      'name': instance.name,
      'id': instance.id,
      'createTime': instance.createTime,
      'createId': instance.createId,
    };
