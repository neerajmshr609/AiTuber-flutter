// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total.point.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TotalPointModel _$TotalPointModelFromJson(Map<String, dynamic> json) =>
    TotalPointModel(
      bonusPoint: json['bonus_point'] as int?,
      paymentPoint: json['payment_point'] as int?,
    );

Map<String, dynamic> _$TotalPointModelToJson(TotalPointModel instance) =>
    <String, dynamic>{
      'bonus_point': instance.bonusPoint,
      'payment_point': instance.paymentPoint,
    };
