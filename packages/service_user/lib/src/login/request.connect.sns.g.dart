// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.connect.sns.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestConectSnsModel _$RequestConectSnsModelFromJson(
        Map<String, dynamic> json) =>
    RequestConectSnsModel(
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
      name: json['name'] as String?,
      snsLogin: json['sns_login'] as String?,
    );

Map<String, dynamic> _$RequestConectSnsModelToJson(
        RequestConectSnsModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'avatar': instance.avatar,
      'name': instance.name,
      'sns_login': instance.snsLogin,
    };
