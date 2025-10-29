// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unseen.notification.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnSeenNoticationModel _$UnSeenNoticationModelFromJson(
        Map<String, dynamic> json) =>
    UnSeenNoticationModel(
      all: json['all'] as int?,
      user: json['user'] as int?,
      campaign: json['campaign'] as int?,
    );

Map<String, dynamic> _$UnSeenNoticationModelToJson(
        UnSeenNoticationModel instance) =>
    <String, dynamic>{
      'all': instance.all,
      'user': instance.user,
      'campaign': instance.campaign,
    };
