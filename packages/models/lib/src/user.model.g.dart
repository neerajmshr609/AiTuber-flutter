// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: json['id'] as int?,
      nickName: json['nick_name'] as String?,
      readConvention: json['read_convention'] as String?,
      birthday: json['birth_day'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      snsLogin: $enumDecodeNullable(_$SnsLoginEnumMap, json['sns_login']),
      avatarPath: json['avatar_path'] as String?,
      email: json['email'] as String?,
      point: json['point'] as int?,
      bonusPoint: json['bonus_point'] as int?,
      lastLogin: json['last_login'] as String?,
      notifyStatus:
          $enumDecodeNullable(_$NotifyStatusEnumMap, json['notify_status']),
      isSns: json['is_sns'] as bool?,
      flgIdolLivestream: json['flg_idol_live_stream'] as bool?,
      flgIdolMessage: json['flg_idol_message'] as bool?,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'nick_name': instance.nickName,
      'read_convention': instance.readConvention,
      'birth_day': instance.birthday,
      'gender': _$GenderEnumMap[instance.gender],
      'sns_login': _$SnsLoginEnumMap[instance.snsLogin],
      'avatar_path': instance.avatarPath,
      'email': instance.email,
      'point': instance.point,
      'bonus_point': instance.bonusPoint,
      'last_login': instance.lastLogin,
      'notify_status': _$NotifyStatusEnumMap[instance.notifyStatus],
      'is_sns': instance.isSns,
      'flg_idol_live_stream': instance.flgIdolLivestream,
      'flg_idol_message': instance.flgIdolMessage,
    };

const _$GenderEnumMap = {
  Gender.female: 'female',
  Gender.male: 'male',
};

const _$SnsLoginEnumMap = {
  SnsLogin.gmail: 'Gmail',
  SnsLogin.line: 'Line',
  SnsLogin.facebook: 'Facebook',
  SnsLogin.twitter: 'Twitter',
};

const _$NotifyStatusEnumMap = {
  NotifyStatus.valid: '有効',
  NotifyStatus.invalid: '無効',
};
