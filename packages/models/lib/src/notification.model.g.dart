// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticationModel _$NoticationModelFromJson(Map<String, dynamic> json) =>
    NoticationModel(
      id: json['id'] as int?,
      readStatus: $enumDecodeNullable(_$ReadStatusEnumMap, json['read_status']),
      message: json['message'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      notifyType:
          $enumDecodeNullable(_$TypeNotifyStatusEnumMap, json['notify_type']),
    );

Map<String, dynamic> _$NoticationModelToJson(NoticationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'read_status': _$ReadStatusEnumMap[instance.readStatus],
      'message': instance.message,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'notify_type': _$TypeNotifyStatusEnumMap[instance.notifyType],
    };

const _$ReadStatusEnumMap = {
  ReadStatus.read: 'read',
  ReadStatus.unread: 'unread',
};

const _$TypeNotifyStatusEnumMap = {
  TypeNotifyStatus.all: 'all',
  TypeNotifyStatus.user: 'user',
  TypeNotifyStatus.campaign: 'campaign',
};
