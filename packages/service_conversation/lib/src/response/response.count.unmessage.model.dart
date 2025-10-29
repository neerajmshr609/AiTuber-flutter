// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'response.count.unmessage.model.g.dart';

@JsonSerializable()
class ResponseCountUnmessageModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final int? data;

  ResponseCountUnmessageModel({
    this.status,
    this.message,
    this.data,
  });

  factory ResponseCountUnmessageModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseCountUnmessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCountUnmessageModelToJson(this);

  ResponseCountUnmessageModel copyWith({
    String? status,
    String? message,
    int? data,
  }) {
    return ResponseCountUnmessageModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
