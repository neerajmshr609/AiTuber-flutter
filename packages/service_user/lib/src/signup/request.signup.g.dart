// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request.signup.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestSignUpModel _$RequestSignUpModelFromJson(Map<String, dynamic> json) =>
    RequestSignUpModel(
      email: json['email'] as String,
      password: json['password'] as String,
      passwordConfirmation: json['password_confirmation'] as String,
      nickName: json['nick_name'] as String,
      readConvention: json['read_convention'] as String,
      avatarPath: json['avatar_path'] as String,
      birthDay: json['birth_day'] as String,
      gender: $enumDecode(_$GenderEnumMap, json['gender']),
    );

Map<String, dynamic> _$RequestSignUpModelToJson(RequestSignUpModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'password_confirmation': instance.passwordConfirmation,
      'nick_name': instance.nickName,
      'read_convention': instance.readConvention,
      'avatar_path': instance.avatarPath,
      'birth_day': instance.birthDay,
      'gender': _$GenderEnumMap[instance.gender]!,
    };

const _$GenderEnumMap = {
  Gender.female: 'female',
  Gender.male: 'male',
};
