// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.conversion.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListConversationModel _$ResponseListConversationModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListConversationModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ConversationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListConversationModelToJson(
        ResponseListConversationModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
