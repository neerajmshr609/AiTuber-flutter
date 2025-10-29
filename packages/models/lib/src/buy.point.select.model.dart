// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'buy.point.select.model.g.dart';

@JsonSerializable()
class BuyPointOptionModel {
  @JsonKey(name: 'point')
  final double? coin;
  @JsonKey(name: 'cost')
  final double? price;
  @JsonKey(name: 'bonus_point')
  final double? bonus;
  @JsonKey(name: 'tags')
  final String? tags;
    @JsonKey(name: 'product_id')
  final String? productId;
  final int? id;
  final bool? isRecomment;
  BuyPointOptionModel({
    this.coin,
    this.price,
    this.bonus,
    this.tags,
    this.productId,
    this.id,
    this.isRecomment,
  });

  BuyPointOptionModel copyWith({
    double? coin,
    double? price,
    double? bonus,
    String? tags,
    String? productId,
    int? id,
    bool? isRecomment,
  }) {
    return BuyPointOptionModel(
      coin: coin ?? this.coin,
      price: price ?? this.price,
      bonus: bonus ?? this.bonus,
      tags: tags ?? this.tags,
      productId: productId ?? this.productId,
      id: id ?? this.id,
      isRecomment: isRecomment ?? this.isRecomment,
    );
  }

  factory BuyPointOptionModel.fromJson(Map<String, dynamic> json) =>
      _$BuyPointOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$BuyPointOptionModelToJson(this);

  List<String> getListTags() {
    if (tags != null) {
      List<String> stringList = tags!.split(",");
      return stringList;
    } else {
      return [];
    }
  }
}
