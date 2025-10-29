// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.send.comment.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseSendCommentModel _$ResponseSendCommentModelFromJson(
        Map<String, dynamic> json) =>
    ResponseSendCommentModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CommentLiveStreamModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseSendCommentModelToJson(
        ResponseSendCommentModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
