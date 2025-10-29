// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login.bonus.response.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginBonusModelResponse _$LoginBonusModelResponseFromJson(
        Map<String, dynamic> json) =>
    LoginBonusModelResponse(
      data: json['data'] == null
          ? null
          : BonusModel.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$LoginBonusModelResponseToJson(
        LoginBonusModelResponse instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };
