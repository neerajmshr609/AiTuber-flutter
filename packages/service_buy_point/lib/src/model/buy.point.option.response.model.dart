// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'buy.point.option.response.model.g.dart';

@JsonSerializable()
class BuyPointOptionResponseModel {
  final String? status;
  final String? message;
  final List<BuyPointOptionModel>? data;
  BuyPointOptionResponseModel({
    this.status,
    this.message,
    required this.data,
  });

  BuyPointOptionResponseModel copyWith({
    String? status,
    String? message,
    List<BuyPointOptionModel>? data,
  }) {
    return BuyPointOptionResponseModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory BuyPointOptionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BuyPointOptionResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$BuyPointOptionResponseModelToJson(this);
}
