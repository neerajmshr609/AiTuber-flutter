// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.get.conversation.with.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseGetConversationWithIdolModel
    _$ResponseGetConversationWithIdolModelFromJson(Map<String, dynamic> json) =>
        ResponseGetConversationWithIdolModel(
          status: json['status'] as String?,
          message: json['message'] as String?,
          data: json['data'] == null
              ? null
              : ConversationModel.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$ResponseGetConversationWithIdolModelToJson(
        ResponseGetConversationWithIdolModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
