// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bonus.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BonusModel _$BonusModelFromJson(Map<String, dynamic> json) => BonusModel(
      coins: json['point'] as int?,
      dayOfNumber: json['day'] as int?,
    );

Map<String, dynamic> _$BonusModelToJson(BonusModel instance) =>
    <String, dynamic>{
      'point': instance.coins,
      'day': instance.dayOfNumber,
    };
