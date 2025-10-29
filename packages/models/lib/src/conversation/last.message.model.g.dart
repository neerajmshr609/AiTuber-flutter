// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last.message.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LastMessageModel _$LastMessageModelFromJson(Map<String, dynamic> json) =>
    LastMessageModel(
      id: json['id  '] as int?,
      conversationId: json['conversation_id'] as int?,
      messageContent: json['message_content'] as String?,
      messageType: json['message_type'] as String?,
      path: json['path'] as String?,
      fileName: json['file_name'] as String?,
      seen: json['seen'] as bool?,
      sentBy: json['sent_by'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$LastMessageModelToJson(LastMessageModel instance) =>
    <String, dynamic>{
      'id  ': instance.id,
      'conversation_id': instance.conversationId,
      'message_content': instance.messageContent,
      'message_type': instance.messageType,
      'path': instance.path,
      'file_name': instance.fileName,
      'sent_by': instance.sentBy,
      'seen': instance.seen,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
