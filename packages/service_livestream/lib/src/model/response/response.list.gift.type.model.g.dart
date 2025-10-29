// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.gift.type.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListGiftTypeModel _$ResponseListGiftTypeModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListGiftTypeModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GiftTypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListGiftTypeModelToJson(
        ResponseListGiftTypeModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
