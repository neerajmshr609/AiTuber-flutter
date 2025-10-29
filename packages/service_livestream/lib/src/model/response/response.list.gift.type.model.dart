// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.gift.type.model.g.dart';

@JsonSerializable()
class ResponseListGiftTypeModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<GiftTypeModel>? data;

  ResponseListGiftTypeModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListGiftTypeModel copyWith({
    String? status,
    String? message,
    List<GiftTypeModel>? data,
  }) {
    return ResponseListGiftTypeModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListGiftTypeModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListGiftTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListGiftTypeModelToJson(this);
}
