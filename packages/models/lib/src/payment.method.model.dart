// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'payment.method.model.g.dart';

@JsonSerializable(explicitToJson: true)
class PaymentMethodModel {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'card')
  final CardPaymentMethod? data;

  PaymentMethodModel({
    this.id,
    this.data,
  });

  WalletType get typeCard => WalletType.values.firstWhere(
      (element) => element.text == data?.wallet?.type,
      orElse: (() => WalletType.card));

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentMethodModelToJson(this);
  PaymentMethodModel copyWith({
    String? id,
    CardPaymentMethod? data,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      data: data ?? this.data,
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CardPaymentMethod {
  @JsonKey(name: 'brand')
  final String? brand;
  @JsonKey(name: 'last4')
  final String? last4;
  @JsonKey(name: 'exp_month')
  final int? expMonth;
  @JsonKey(name: 'exp_year')
  final int? expYear;
  @JsonKey(name: 'wallet')
  final WalletModel? wallet;

  CardPaymentMethod({
    this.brand,
    this.last4,
    this.expMonth,
    this.expYear,
    this.wallet,
  });

  factory CardPaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$CardPaymentMethodFromJson(json);

  Map<String, dynamic> toJson() => _$CardPaymentMethodToJson(this);
  CardPaymentMethod copyWith({
    String? brand,
    String? last4,
    int? expMonth,
    int? expYear,
    WalletModel? wallet,
  }) {
    return CardPaymentMethod(
      brand: brand ?? this.brand,
      last4: last4 ?? this.last4,
      expMonth: expMonth ?? this.expMonth,
      expYear: expYear ?? this.expYear,
      wallet: wallet ?? this.wallet,
    );
  }
}

@JsonSerializable(explicitToJson: true)
class WalletModel {
  @JsonKey(name: 'type')
  final String? type;

  WalletModel({
    this.type,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletModelToJson(this);
  WalletModel copyWith({
    String? type,
  }) {
    return WalletModel(
      type: type ?? this.type,
    );
  }
}

enum WalletType {
  apple('apple_pay'),
  card('card'),
  google('google_pay');

  const WalletType(this.text);

  final String text;
}
