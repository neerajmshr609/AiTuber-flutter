// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
part 'response.signup.g.dart';
@JsonSerializable()
class ResponseSignupModel {
  final String status;
  final String message;
  ResponseSignupModel({
    required this.status,
    required this.message,
  });
  

  ResponseSignupModel copyWith({
    String? status,
    String? message,
  }) {
    return ResponseSignupModel(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory ResponseSignupModel.fromJson(Map<String, dynamic> json) => _$ResponseSignupModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseSignupModelToJson(this);
}
