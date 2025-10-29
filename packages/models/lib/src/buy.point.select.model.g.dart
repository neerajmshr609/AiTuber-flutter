// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buy.point.select.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuyPointOptionModel _$BuyPointOptionModelFromJson(Map<String, dynamic> json) =>
    BuyPointOptionModel(
      coin: (json['point'] as num?)?.toDouble(),
      price: (json['cost'] as num?)?.toDouble(),
      bonus: (json['bonus_point'] as num?)?.toDouble(),
      tags: json['tags'] as String?,
      productId: json['product_id'] as String?,
      id: json['id'] as int?,
      isRecomment: json['isRecomment'] as bool?,
    );

Map<String, dynamic> _$BuyPointOptionModelToJson(
        BuyPointOptionModel instance) =>
    <String, dynamic>{
      'point': instance.coin,
      'cost': instance.price,
      'bonus_point': instance.bonus,
      'tags': instance.tags,
      'product_id': instance.productId,
      'id': instance.id,
      'isRecomment': instance.isRecomment,
    };
