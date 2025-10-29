// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'noti.convert.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotiConvertModel _$NotiConvertModelFromJson(Map<String, dynamic> json) =>
    NotiConvertModel(
      type: json['type'] as String?,
      data: json['data'] as String?,
      id: json['id'] as String?,
      badge: json['badge'] as String?,
    );

Map<String, dynamic> _$NotiConvertModelToJson(NotiConvertModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'data': instance.data,
      'id': instance.id,
      'badge': instance.badge,
    };
