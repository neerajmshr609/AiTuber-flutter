// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.login.user.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLoginUserModel _$ResponseLoginUserModelFromJson(
        Map<String, dynamic> json) =>
    ResponseLoginUserModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UserModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseLoginUserModelToJson(
        ResponseLoginUserModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
