// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'checkout.response.model.g.dart';

@JsonSerializable()
class CheckoutResponseModel {
  final String? status;
  final String? message;
  CheckoutResponseModel({
    this.status,
    this.message,
  });

  CheckoutResponseModel copyWith({
    String? status,
    String? message,
  }) {
    return CheckoutResponseModel(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  factory CheckoutResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutResponseModelToJson(this);
}
