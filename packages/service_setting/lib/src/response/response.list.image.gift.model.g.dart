// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.image.gift.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListImageGiftModel _$ResponseListImageGiftModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListImageGiftModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ResponseListImageGiftModelToJson(
        ResponseListImageGiftModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
