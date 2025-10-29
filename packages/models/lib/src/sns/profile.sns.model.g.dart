// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.sns.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileSnsModel _$ProfileSnsModelFromJson(Map<String, dynamic> json) =>
    ProfileSnsModel(
      uid: json['uid'] as String?,
      avatar: json['avatar'] as String?,
      name: json['name'] as String?,
      snsLogin: json['sns_login'] as String?,
    );

Map<String, dynamic> _$ProfileSnsModelToJson(ProfileSnsModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'avatar': instance.avatar,
      'name': instance.name,
      'sns_login': instance.snsLogin,
    };
