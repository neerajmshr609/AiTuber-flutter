// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment.live.stream.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentLiveStreamModel _$CommentLiveStreamModelFromJson(
        Map<String, dynamic> json) =>
    CommentLiveStreamModel(
      json['userAvatarPath'] as String?,
      json['userNickName'] as String?,
      json['comment'] as String?,
      json['id'] as int?,
      json['createTime'] as String?,
      json['createId'] as int?,
      $enumDecodeNullable(_$TypeCommentEnumMap, json['type']),
    );

Map<String, dynamic> _$CommentLiveStreamModelToJson(
        CommentLiveStreamModel instance) =>
    <String, dynamic>{
      'userAvatarPath': instance.avarPath,
      'userNickName': instance.name,
      'comment': instance.comment,
      'id': instance.id,
      'createTime': instance.createTime,
      'createId': instance.createId,
      'type': _$TypeCommentEnumMap[instance.type],
    };

const _$TypeCommentEnumMap = {
  TypeComment.chat: 'chat',
  TypeComment.noti: 'noti',
};
