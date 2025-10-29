// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.notification.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListNotificationModel _$ResponseListNotificationModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListNotificationModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NoticationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListNotificationModelToJson(
        ResponseListNotificationModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
