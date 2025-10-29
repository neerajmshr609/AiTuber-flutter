// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseIdolModel _$ResponseIdolModelFromJson(Map<String, dynamic> json) =>
    ResponseIdolModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      detail: json['detail'] as String?,
      data: json['data'] == null
          ? null
          : HandleResponseDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseIdolModelToJson(ResponseIdolModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'detail': instance.detail,
      'data': instance.data?.toJson(),
    };

HandleResponseDataModel _$HandleResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    HandleResponseDataModel(
      idol: json['idol'] == null
          ? null
          : IdolModel.fromJson(json['idol'] as Map<String, dynamic>),
      followed: json['followed'] as bool?,
      followerCount: json['follower_count'] as int?,
    );

Map<String, dynamic> _$HandleResponseDataModelToJson(
        HandleResponseDataModel instance) =>
    <String, dynamic>{
      'idol': instance.idol?.toJson(),
      'followed': instance.followed,
      'follower_count': instance.followerCount,
    };
