// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.bonus.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseListBonusModel {
  final List<BonusModel>? data;
  final String? status;
  final String? message;

  ResponseListBonusModel({
    this.data,
    this.status,
    this.message,
  });

  ResponseListBonusModel copyWith({
    List<BonusModel>? data,
    String? status,
    String? message,
  }) {
    return ResponseListBonusModel(
      data: data ?? this.data,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory ResponseListBonusModel.fromJson(Map<String, dynamic> json) => _$ResponseListBonusModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListBonusModelToJson(this);
}
