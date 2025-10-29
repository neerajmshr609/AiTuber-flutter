// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'response.list.image.gift.model.g.dart';

@JsonSerializable()
class ResponseListImageGiftModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<String>? data;

  ResponseListImageGiftModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListImageGiftModel copyWith({
    String? status,
    String? message,
    List<String>? data,
  }) {
    return ResponseListImageGiftModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListImageGiftModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListImageGiftModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListImageGiftModelToJson(this);
}
