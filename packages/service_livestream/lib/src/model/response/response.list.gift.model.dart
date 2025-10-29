// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.gift.model.g.dart';

@JsonSerializable()
class ResponseListGiftModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<GiftLiveStreamModel>? data;

  ResponseListGiftModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListGiftModel copyWith({
    String? status,
    String? message,
    List<GiftLiveStreamModel>? data,
  }) {
    return ResponseListGiftModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListGiftModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListGiftModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListGiftModelToJson(this);
}
