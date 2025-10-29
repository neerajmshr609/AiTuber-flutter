// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
      id: json['id'] as int?,
      message: json['message'] as String?,
      type: $enumDecodeNullable(_$MessageTypeEnumMap, json['type']),
      linkFile: json['linkFile'] as String?,
      createTime: json['createTime'] as String?,
      fileName: json['fileName'] as String?,
      createUserId: json['createUserId'] as int?,
      createUserImage: json['createUserImage'] as String?,
      userCallId: json['userCallId'] as int?,
      userReceiveId: json['userReceiveId'] as int?,
      totalTimeInMiliseconds: json['totalTimeInMiliseconds'] as int?,
      sendBy: $enumDecodeNullable(_$MessageSendByEnumMap, json['sent_by']),
    );

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'type': _$MessageTypeEnumMap[instance.type],
      'linkFile': instance.linkFile,
      'createTime': instance.createTime,
      'fileName': instance.fileName,
      'createUserId': instance.createUserId,
      'createUserImage': instance.createUserImage,
      'userCallId': instance.userCallId,
      'userReceiveId': instance.userReceiveId,
      'totalTimeInMiliseconds': instance.totalTimeInMiliseconds,
      'sent_by': _$MessageSendByEnumMap[instance.sendBy],
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.audio: 'audio',
  MessageType.image: 'image',
};

const _$MessageSendByEnumMap = {
  MessageSendBy.idol: 'idol',
  MessageSendBy.user: 'user',
};
