// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenModel _$TokenModelFromJson(Map<String, dynamic> json) => TokenModel(
      token: json['token'] as String,
      refreshToken: json['refreshToken'] as String,
      expireTime: json['expireTime'] as String,
      refreshTokenExpireTime: json['refreshTokenExpireTime'] as String,
    );

Map<String, dynamic> _$TokenModelToJson(TokenModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'refreshToken': instance.refreshToken,
      'expireTime': instance.expireTime,
      'refreshTokenExpireTime': instance.refreshTokenExpireTime,
    };

ResponseCheckLoginSns _$ResponseCheckLoginSnsFromJson(
        Map<String, dynamic> json) =>
    ResponseCheckLoginSns(
      type: $enumDecodeNullable(_$TypeLoginSnsEnumMap, json['type']),
      token: json['token'] as String?,
      profileSnsModel: json['profileSnsModel'] == null
          ? null
          : ProfileSnsModel.fromJson(
              json['profileSnsModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseCheckLoginSnsToJson(
        ResponseCheckLoginSns instance) =>
    <String, dynamic>{
      'type': _$TypeLoginSnsEnumMap[instance.type],
      'token': instance.token,
      'profileSnsModel': instance.profileSnsModel,
    };

const _$TypeLoginSnsEnumMap = {
  TypeLoginSns.login: 'login',
  TypeLoginSns.register: 'register',
};
