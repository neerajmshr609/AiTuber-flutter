// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import '../request/request.send.gift.to.firebase.model.dart';

part 'response.send.gift.model.g.dart';

@JsonSerializable()
class ResponseSendGiftModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'detail')
  final String? detail;
  @JsonKey(name: 'data')
  final RequestSendGiftToFireBaseModel? data;

  ResponseSendGiftModel({
    this.status,
    this.message,
    this.detail,
    this.data,
  });

  ResponseSendGiftModel copyWith({
    String? status,
    String? message,
    String? detail,
    RequestSendGiftToFireBaseModel? data,
  }) {
    return ResponseSendGiftModel(
      status: status ?? this.status,
      message: message ?? this.message,
      detail: detail ?? this.detail,
      data: data ?? this.data,
    );
  }

  factory ResponseSendGiftModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseSendGiftModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseSendGiftModelToJson(this);
}
