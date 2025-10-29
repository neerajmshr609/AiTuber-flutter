// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction.live.stream.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionLiveStreamModel _$ReactionLiveStreamModelFromJson(
        Map<String, dynamic> json) =>
    ReactionLiveStreamModel(
      json['icon'] as String?,
      json['reactionId'] as int?,
      json['createTime'] as String?,
      json['createId'] as int?,
    );

Map<String, dynamic> _$ReactionLiveStreamModelToJson(
        ReactionLiveStreamModel instance) =>
    <String, dynamic>{
      'icon': instance.icon,
      'reactionId': instance.id,
      'createTime': instance.createTime,
      'createId': instance.createId,
    };
