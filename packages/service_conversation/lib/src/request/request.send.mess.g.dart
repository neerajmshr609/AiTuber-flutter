// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.send.mess.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestSendMessModel _$RequestSendMessModelFromJson(
        Map<String, dynamic> json) =>
    RequestSendMessModel(
      conversationId: json['conversation_id'] as int?,
      message: json['message'] as String?,
      type: json['type'] as String?,
      path: json['path'] as String?,
      fileName: json['file_name'] as String?,
    );

Map<String, dynamic> _$RequestSendMessModelToJson(
        RequestSendMessModel instance) =>
    <String, dynamic>{
      'conversation_id': instance.conversationId,
      'message': instance.message,
      'type': instance.type,
      'path': instance.path,
      'file_name': instance.fileName,
    };
