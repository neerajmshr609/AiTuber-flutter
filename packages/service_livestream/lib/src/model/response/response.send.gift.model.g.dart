// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.send.gift.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseSendGiftModel _$ResponseSendGiftModelFromJson(
        Map<String, dynamic> json) =>
    ResponseSendGiftModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      detail: json['detail'] as String?,
      data: json['data'] == null
          ? null
          : RequestSendGiftToFireBaseModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseSendGiftModelToJson(
        ResponseSendGiftModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'detail': instance.detail,
      'data': instance.data,
    };
