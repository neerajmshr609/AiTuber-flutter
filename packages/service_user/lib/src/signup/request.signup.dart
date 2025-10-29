// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'request.signup.g.dart';
@JsonSerializable()
class RequestSignUpModel {
  String email;
  String password;
  @JsonKey(name: 'password_confirmation')
  String passwordConfirmation;
  @JsonKey(name: 'nick_name')
  String nickName;
  @JsonKey(name: 'read_convention')
  String readConvention;
  @JsonKey(name: 'avatar_path')
  String avatarPath;
  @JsonKey(name: 'birth_day')
  String birthDay;
  Gender gender;
  RequestSignUpModel({
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.nickName,
    required this.readConvention,
    required this.avatarPath,
    required this.birthDay,
    required this.gender,
  });

  RequestSignUpModel copyWith({
    String? email,
    String? password,
    String? passwordConfirmation,
    String? nickName,
    String? readConvention,
    String? avatarPath,
    String? birthDay,
    Gender? gender,
  }) {
    return RequestSignUpModel(
      email: email ?? this.email,
      password: password ?? this.password,
      passwordConfirmation: passwordConfirmation ?? this.passwordConfirmation,
      nickName: nickName ?? this.nickName,
      readConvention: readConvention ?? this.readConvention,
      avatarPath: avatarPath ?? this.avatarPath,
      birthDay: birthDay ?? this.birthDay,
      gender: gender ?? this.gender,
    );
  }

  factory RequestSignUpModel.fromJson(Map<String, dynamic> json) => _$RequestSignUpModelFromJson(json);

  Map<String, dynamic>toJson() => _$RequestSignUpModelToJson(this);
}
