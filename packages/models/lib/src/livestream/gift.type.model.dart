// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'gift.type.model.g.dart';

@JsonSerializable()
class GiftTypeModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'name')
  final String? name;

  GiftTypeModel({
    this.id,
    this.name,
  });

  GiftTypeModel copyWith({
    int? id,
    String? name,
  }) {
    return GiftTypeModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory GiftTypeModel.fromJson(Map<String, dynamic> json) =>
      _$GiftTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftTypeModelToJson(this);
}
