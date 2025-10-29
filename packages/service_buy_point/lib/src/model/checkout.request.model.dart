// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'checkout.request.model.g.dart';

@JsonSerializable()
class CheckoutRequestModel {
  @JsonKey(name: 'point_option_id')
  final int? idOption;
  @JsonKey(name: 'payment_method_id')
  final String? paymentMethodId;
  CheckoutRequestModel({
    this.idOption,
    this.paymentMethodId,
  });

  CheckoutRequestModel copyWith({
    int? amount,
    String? paymentMethodId,
  }) {
    return CheckoutRequestModel(
      idOption: idOption ?? this.idOption,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
    );
  }

  factory CheckoutRequestModel.fromJson(Map<String, dynamic> json) => _$CheckoutRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckoutRequestModelToJson(this);
}
