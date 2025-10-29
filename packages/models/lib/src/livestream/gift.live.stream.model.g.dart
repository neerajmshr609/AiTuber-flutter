// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift.live.stream.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftLiveStreamModel _$GiftLiveStreamModelFromJson(Map<String, dynamic> json) =>
    GiftLiveStreamModel(
      id: json['id'] as int?,
      iconPath: json['icon_path'] as String?,
      name: json['name'] as String?,
      point: json['point'] as int?,
      effectType: json['effect_type'] as String?,
      effectContent: json['effect_content'] as String?,
      effectPath: json['effect_path'] as String?,
    );

Map<String, dynamic> _$GiftLiveStreamModelToJson(
        GiftLiveStreamModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'icon_path': instance.iconPath,
      'name': instance.name,
      'point': instance.point,
      'effect_type': instance.effectType,
      'effect_content': instance.effectContent,
      'effect_path': instance.effectPath,
    };
