// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'login.bonus.response.model.g.dart';

@JsonSerializable(explicitToJson: true)
class LoginBonusModelResponse {
  final BonusModel? data;
  final String? status;
  final String? message;

  LoginBonusModelResponse({
    this.data,
    this.status,
    this.message,
  });

  LoginBonusModelResponse copyWith({
    BonusModel? data,
    String? status,
    String? message,
  }) {
    return LoginBonusModelResponse(
      data: data ?? this.data,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory LoginBonusModelResponse.fromJson(Map<String, dynamic> json) => _$LoginBonusModelResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginBonusModelResponseToJson(this);
}
