// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'cache.register.model.g.dart';

@JsonSerializable()
class CacheRegisterModel {
  final String? email;
  final String? password;
  final String? avatar;
  final String? name;
  final String? readName;
  final Gender? gender;
  final String? birthDay;
  final bool? reOpen;
  CacheRegisterModel({
    this.email,
    this.password,
    this.avatar,
    this.name,
    this.readName,
    this.gender,
    this.birthDay,
    this.reOpen,
  });

  CacheRegisterModel copyWith({
    String? email,
    String? password,
    String? avatar,
    String? name,
    String? readName,
    Gender? gender,
    String? birthDay,
    bool? reOpen,
  }) {
    return CacheRegisterModel(
      email: email ?? this.email,
      password: password ?? this.password,
      avatar: avatar ?? this.avatar,
      name: name ?? this.name,
      readName: readName ?? this.readName,
      gender: gender ?? this.gender,
      birthDay: birthDay ?? this.birthDay,
      reOpen: reOpen ?? this.reOpen,
    );
  }

  factory CacheRegisterModel.fromJson(Map<String, dynamic> json) =>
      _$CacheRegisterModelFromJson(json);

  Map<String, dynamic> toJson() => _$CacheRegisterModelToJson(this);
}
