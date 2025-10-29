// ignore_for_file: public_member_api_docs, sort_constructors_first, depend_on_referenced_packages
import 'dart:core';

import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.total.point.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseTotalPointModel {
  @JsonKey(name: 'status')
  String? status;
  @JsonKey(name: 'message')
  String? message;
  @JsonKey(name: 'data')
  TotalPointModel? data;
  ResponseTotalPointModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseTotalPointModel copyWith({
    String? status,
    String? message,
    TotalPointModel? data,
  }) {
    return ResponseTotalPointModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseTotalPointModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseTotalPointModelFromJson(json);
  Map<String, dynamic> toJson() => _$ResponseTotalPointModelToJson(this);
}
