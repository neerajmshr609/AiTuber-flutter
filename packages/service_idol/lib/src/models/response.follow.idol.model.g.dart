// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.follow.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseFollowIdolModel _$ResponseFollowIdolModelFromJson(
        Map<String, dynamic> json) =>
    ResponseFollowIdolModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$ResponseFollowIdolModelToJson(
        ResponseFollowIdolModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'detail': instance.detail,
    };
