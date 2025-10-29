// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout.request.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutRequestModel _$CheckoutRequestModelFromJson(
        Map<String, dynamic> json) =>
    CheckoutRequestModel(
      idOption: json['point_option_id'] as int?,
      paymentMethodId: json['payment_method_id'] as String?,
    );

Map<String, dynamic> _$CheckoutRequestModelToJson(
        CheckoutRequestModel instance) =>
    <String, dynamic>{
      'point_option_id': instance.idOption,
      'payment_method_id': instance.paymentMethodId,
    };
