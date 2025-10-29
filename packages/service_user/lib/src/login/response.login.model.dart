import 'dart:core';

import 'package:json_annotation/json_annotation.dart';

part 'response.login.model.g.dart';

@JsonSerializable()
class ResponseLoginModel {
  final String? status;
  final String? token;
  final String? message;
  final String? detail;
  ResponseLoginModel({
    this.status,
    this.token,
    this.message,
    this.detail,
  });

  ResponseLoginModel copyWith({
    String? status,
    String? token,
    String? message,
    String? detail,
  }) {
    return ResponseLoginModel(
      status: status ?? this.status,
      token: token ?? this.token,
      message: message ?? this.message,
      detail: detail ?? this.detail,
    );
  }

  factory ResponseLoginModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseLoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseLoginModelToJson(this);
}
