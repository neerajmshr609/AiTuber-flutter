// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'service.payment.method.response.g.dart';

@JsonSerializable()
class ServicePaymentMethodReponse {
  final String? status;
  final String? message;
  final List<PaymentMethodModel>? data;
  ServicePaymentMethodReponse({
    this.status,
    this.message,
    this.data,
  });

  ServicePaymentMethodReponse copyWith({
    String? status,
    String? message,
    List<PaymentMethodModel>? data,
  }) {
    return ServicePaymentMethodReponse(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ServicePaymentMethodReponse.fromJson(Map<String, dynamic> json) =>
      _$ServicePaymentMethodReponseFromJson(json);

  Map<String, dynamic> toJson() => _$ServicePaymentMethodReponseToJson(this);
}
