// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.login.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLoginModel _$ResponseLoginModelFromJson(Map<String, dynamic> json) =>
    ResponseLoginModel(
      status: json['status'] as String?,
      token: json['token'] as String?,
      message: json['message'] as String?,
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$ResponseLoginModelToJson(ResponseLoginModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'token': instance.token,
      'message': instance.message,
      'detail': instance.detail,
    };
