// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.check.login.sns.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCheckLoginSnsModel _$ResponseCheckLoginSnsModelFromJson(
        Map<String, dynamic> json) =>
    ResponseCheckLoginSnsModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ResponseCheckLoginSns.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseCheckLoginSnsModelToJson(
        ResponseCheckLoginSnsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
