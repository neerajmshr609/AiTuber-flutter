// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'response.conect.sns.model.g.dart';

@JsonSerializable()
class ResponseConectSnsModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;

  ResponseConectSnsModel({
    this.status,
    this.message,
  });

  ResponseConectSnsModel copyWith({
    String? status,
    String? message,
  }) {
    return ResponseConectSnsModel(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory ResponseConectSnsModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseConectSnsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseConectSnsModelToJson(this);
}
