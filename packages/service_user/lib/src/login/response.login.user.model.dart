// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:core';

import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.login.user.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseLoginUserModel {
  String? status;
  String? message;
  UserModel? data;
  ResponseLoginUserModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseLoginUserModel copyWith({
    String? status,
    String? message,
    UserModel? data,
  }) {
    return ResponseLoginUserModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseLoginUserModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseLoginUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseLoginUserModelToJson(this);
}
