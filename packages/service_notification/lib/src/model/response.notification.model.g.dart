// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.notification.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseNotificationModel _$ResponseNotificationModelFromJson(
        Map<String, dynamic> json) =>
    ResponseNotificationModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : NoticationModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseNotificationModelToJson(
        ResponseNotificationModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
