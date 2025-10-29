import 'package:json_annotation/json_annotation.dart';

part 'total.point.model.g.dart';

@JsonSerializable()
class TotalPointModel {
  @JsonKey(name: 'bonus_point')
  final int? bonusPoint;
  @JsonKey(name: 'payment_point')
  final int? paymentPoint;

  TotalPointModel({
    this.bonusPoint,
    this.paymentPoint,
  });

  factory TotalPointModel.fromJson(Map<String, dynamic> json) =>
      _$TotalPointModelFromJson(json);

  Map<String, dynamic> toJson() => _$TotalPointModelToJson(this);

  TotalPointModel copyWith({int? bonusPoint, int? paymentPoint}) {
    return TotalPointModel(
      bonusPoint: bonusPoint ?? this.bonusPoint,
      paymentPoint: paymentPoint ?? this.paymentPoint,
    );
  }
}
