// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.conect.sns.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseConectSnsModel _$ResponseConectSnsModelFromJson(
        Map<String, dynamic> json) =>
    ResponseConectSnsModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ResponseConectSnsModelToJson(
        ResponseConectSnsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
