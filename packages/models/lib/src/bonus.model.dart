import 'package:json_annotation/json_annotation.dart';

part 'bonus.model.g.dart';

@JsonSerializable()
class BonusModel {
  @JsonKey(name: 'point')
  final int? coins;
  @JsonKey(name: 'day')
  final int? dayOfNumber;
  BonusModel({
    this.coins,
    this.dayOfNumber,
  });

  BonusModel copyWith({
    int? coins,
    int? dayOfNumber,
  }) {
    return BonusModel(
      coins: coins ?? this.coins,
      dayOfNumber: dayOfNumber ?? this.dayOfNumber,
    );
  }

  factory BonusModel.fromJson(Map<String, dynamic> json) => _$BonusModelFromJson(json);

  Map<String, dynamic> toJson() => _$BonusModelToJson(this);
}
