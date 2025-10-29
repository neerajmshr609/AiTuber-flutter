// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conect.sns.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConectSnsModel _$ConectSnsModelFromJson(Map<String, dynamic> json) =>
    ConectSnsModel(
      id: json['id'] as int?,
      userId: json['user_id'] as int?,
      avatar: json['avatar'] as String?,
      name: json['name'] as String?,
      snsLogin: json['sns_login'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      isAdmin: json['is_admin'] as bool?,
    );

Map<String, dynamic> _$ConectSnsModelToJson(ConectSnsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'avatar': instance.avatar,
      'name': instance.name,
      'sns_login': instance.snsLogin,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'is_admin': instance.isAdmin,
    };
