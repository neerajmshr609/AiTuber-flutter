// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.get.list.message.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseGetListMessageModel _$ResponseGetListMessageModelFromJson(
        Map<String, dynamic> json) =>
    ResponseGetListMessageModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>)
          .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseGetListMessageModelToJson(
        ResponseGetListMessageModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
