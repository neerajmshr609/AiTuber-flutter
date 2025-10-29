// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.gift.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListGiftModel _$ResponseListGiftModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListGiftModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GiftLiveStreamModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListGiftModelToJson(
        ResponseListGiftModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
