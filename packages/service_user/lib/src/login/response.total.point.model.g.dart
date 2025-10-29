// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.total.point.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseTotalPointModel _$ResponseTotalPointModelFromJson(
        Map<String, dynamic> json) =>
    ResponseTotalPointModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TotalPointModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseTotalPointModelToJson(
        ResponseTotalPointModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
