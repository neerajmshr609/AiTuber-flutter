// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.unseen.notification.mode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseUnSeenNotificationModel _$ResponseUnSeenNotificationModelFromJson(
        Map<String, dynamic> json) =>
    ResponseUnSeenNotificationModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UnSeenNoticationModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseUnSeenNotificationModelToJson(
        ResponseUnSeenNotificationModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
