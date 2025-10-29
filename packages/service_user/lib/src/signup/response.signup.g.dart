// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.signup.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseSignupModel _$ResponseSignupModelFromJson(Map<String, dynamic> json) =>
    ResponseSignupModel(
      status: json['status'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ResponseSignupModelToJson(
        ResponseSignupModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
