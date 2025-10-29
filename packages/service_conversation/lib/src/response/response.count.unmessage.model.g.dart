// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.count.unmessage.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCountUnmessageModel _$ResponseCountUnmessageModelFromJson(
        Map<String, dynamic> json) =>
    ResponseCountUnmessageModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] as int?,
    );

Map<String, dynamic> _$ResponseCountUnmessageModelToJson(
        ResponseCountUnmessageModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
