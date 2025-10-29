// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.method.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentMethodModel _$PaymentMethodModelFromJson(Map<String, dynamic> json) =>
    PaymentMethodModel(
      id: json['id'] as String?,
      data: json['card'] == null
          ? null
          : CardPaymentMethod.fromJson(json['card'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaymentMethodModelToJson(PaymentMethodModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'card': instance.data?.toJson(),
    };

CardPaymentMethod _$CardPaymentMethodFromJson(Map<String, dynamic> json) =>
    CardPaymentMethod(
      brand: json['brand'] as String?,
      last4: json['last4'] as String?,
      expMonth: json['exp_month'] as int?,
      expYear: json['exp_year'] as int?,
      wallet: json['wallet'] == null
          ? null
          : WalletModel.fromJson(json['wallet'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CardPaymentMethodToJson(CardPaymentMethod instance) =>
    <String, dynamic>{
      'brand': instance.brand,
      'last4': instance.last4,
      'exp_month': instance.expMonth,
      'exp_year': instance.expYear,
      'wallet': instance.wallet?.toJson(),
    };

WalletModel _$WalletModelFromJson(Map<String, dynamic> json) => WalletModel(
      type: json['type'] as String?,
    );

Map<String, dynamic> _$WalletModelToJson(WalletModel instance) =>
    <String, dynamic>{
      'type': instance.type,
    };
