// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.comment.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListCommentModel _$ResponseListCommentModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListCommentModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ResponseCommentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListCommentModelToJson(
        ResponseListCommentModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

ResponseCommentModel _$ResponseCommentModelFromJson(
        Map<String, dynamic> json) =>
    ResponseCommentModel(
      avarPath: json['avartar_path'] as String?,
      name: json['user_name'] as String?,
      comment: json['comment'] as String?,
      id: json['id'] as int?,
      createTime: json['createTime'] as String?,
      createId: json['createId'] as int?,
      type: $enumDecodeNullable(_$TypeCommentEnumMap, json['type']),
    );

Map<String, dynamic> _$ResponseCommentModelToJson(
        ResponseCommentModel instance) =>
    <String, dynamic>{
      'avartar_path': instance.avarPath,
      'user_name': instance.name,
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
