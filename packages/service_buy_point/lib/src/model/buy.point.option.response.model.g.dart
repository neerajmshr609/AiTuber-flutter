// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buy.point.option.response.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuyPointOptionResponseModel _$BuyPointOptionResponseModelFromJson(
        Map<String, dynamic> json) =>
    BuyPointOptionResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BuyPointOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BuyPointOptionResponseModelToJson(
        BuyPointOptionResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
