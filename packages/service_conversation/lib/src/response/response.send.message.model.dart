// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.send.message.model.g.dart';

@JsonSerializable()
class ResponseSendMessageModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final MessageModel? data;

  ResponseSendMessageModel({
    this.status,
    this.message,
    this.data,
  });

  factory ResponseSendMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseSendMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseSendMessageModelToJson(this);

  ResponseSendMessageModel copyWith({
    String? status,
    String? message,
    MessageModel? data,
  }) {
    return ResponseSendMessageModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
