// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache.register.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CacheRegisterModel _$CacheRegisterModelFromJson(Map<String, dynamic> json) =>
    CacheRegisterModel(
      email: json['email'] as String?,
      password: json['password'] as String?,
      avatar: json['avatar'] as String?,
      name: json['name'] as String?,
      readName: json['readName'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      birthDay: json['birthDay'] as String?,
      reOpen: json['reOpen'] as bool?,
    );

Map<String, dynamic> _$CacheRegisterModelToJson(CacheRegisterModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'avatar': instance.avatar,
      'name': instance.name,
      'readName': instance.readName,
      'gender': _$GenderEnumMap[instance.gender],
      'birthDay': instance.birthDay,
      'reOpen': instance.reOpen,
    };

const _$GenderEnumMap = {
  Gender.female: 'female',
  Gender.male: 'male',
};
