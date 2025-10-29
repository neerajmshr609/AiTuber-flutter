// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.send.message.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseSendMessageModel _$ResponseSendMessageModelFromJson(
        Map<String, dynamic> json) =>
    ResponseSendMessageModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MessageModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseSendMessageModelToJson(
        ResponseSendMessageModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
