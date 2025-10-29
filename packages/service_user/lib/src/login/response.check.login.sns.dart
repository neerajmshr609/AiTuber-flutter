// ignore_for_file: public_member_api_docs, sort_constructors_first, depend_on_referenced_packages
import 'dart:core';

import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.check.login.sns.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseCheckLoginSnsModel {
  @JsonKey(name: 'status')
  String? status;
  @JsonKey(name: 'message')
  String? message;
  @JsonKey(name: 'data')
  ResponseCheckLoginSns? data;
  ResponseCheckLoginSnsModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseCheckLoginSnsModel copyWith({
    String? status,
    String? message,
    ResponseCheckLoginSns? data,
  }) {
    return ResponseCheckLoginSnsModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseCheckLoginSnsModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseCheckLoginSnsModelFromJson(json);
  Map<String, dynamic> toJson() => _$ResponseCheckLoginSnsModelToJson(this);
}
