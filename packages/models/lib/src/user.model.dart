// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'enum.dart';

part 'user.model.g.dart';

@JsonSerializable()
class UserModel {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'nick_name')
  final String? nickName;

  @JsonKey(name: 'read_convention')
  final String? readConvention;

  @JsonKey(name: 'birth_day')
  final String? birthday;

  @JsonKey(name: 'gender')
  final Gender? gender;

  @JsonKey(name: 'sns_login')
  final SnsLogin? snsLogin;

  @JsonKey(name: 'avatar_path')
  final String? avatarPath;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'point')
  final int? point;

  @JsonKey(name: 'bonus_point')
  final int? bonusPoint;

  @JsonKey(name: 'last_login')
  final String? lastLogin;

  @JsonKey(name: 'notify_status')
  final NotifyStatus? notifyStatus;

  @JsonKey(name: 'is_sns')
  final bool? isSns;

  @JsonKey(name: 'flg_idol_live_stream')
  final bool? flgIdolLivestream;

  @JsonKey(name: 'flg_idol_message')
  final bool? flgIdolMessage;

  const UserModel({
    this.id,
    this.nickName,
    this.readConvention,
    this.birthday,
    this.gender,
    this.snsLogin,
    this.avatarPath,
    this.email,
    this.point,
    this.bonusPoint,
    this.lastLogin,
    this.notifyStatus,
    this.isSns,
    this.flgIdolLivestream,
    this.flgIdolMessage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    int? id,
    String? nickName,
    String? readConvention,
    String? birthday,
    Gender? gender,
    SnsLogin? snsLogin,
    String? avatarPath,
    String? email,
    int? point,
    int? bonusPoint,
    String? lastLogin,
    NotifyStatus? notifyStatus,
    bool? isSns,
    bool? flgIdolLivestream,
    bool? flgIdolMessage,
  }) {
    return UserModel(
      id: id ?? this.id,
      nickName: nickName ?? this.nickName,
      readConvention: readConvention ?? this.readConvention,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
      snsLogin: snsLogin ?? this.snsLogin,
      avatarPath: avatarPath ?? this.avatarPath,
      email: email ?? this.email,
      point: point ?? this.point,
      bonusPoint: bonusPoint ?? this.bonusPoint,
      lastLogin: lastLogin ?? this.lastLogin,
      notifyStatus: notifyStatus ?? this.notifyStatus,
      isSns: isSns ?? this.isSns,
      flgIdolLivestream: flgIdolLivestream ?? this.flgIdolLivestream,
      flgIdolMessage: flgIdolMessage ?? this.flgIdolMessage,
    );
  }

  int totalPoint() {
    int point = this.point ?? 0;
    int bonusPoint = this.bonusPoint ?? 0;
    return point + bonusPoint;
  }
}
