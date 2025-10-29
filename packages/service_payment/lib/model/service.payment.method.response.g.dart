// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.payment.method.response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicePaymentMethodReponse _$ServicePaymentMethodReponseFromJson(
        Map<String, dynamic> json) =>
    ServicePaymentMethodReponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PaymentMethodModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServicePaymentMethodReponseToJson(
        ServicePaymentMethodReponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
