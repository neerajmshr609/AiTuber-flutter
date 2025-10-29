// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'gift.live.stream.model.g.dart';

@JsonSerializable()
class GiftLiveStreamModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'icon_path')
  final String? iconPath;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'point')
  final int? point;
  @JsonKey(name: 'effect_type')
  final String? effectType;
  @JsonKey(name: 'effect_content')
  final String? effectContent;
  @JsonKey(name: 'effect_path')
  final String? effectPath;

  GiftLiveStreamModel({
    this.id,
    this.iconPath,
    this.name,
    this.point,
    this.effectType,
    this.effectContent,
    this.effectPath,
  });

  GiftLiveStreamModel copyWith({
    int? id,
    String? iconPath,
    String? name,
    int? point,
    String? effectType,
    String? effectContent,
    String? effectPath,
  }) {
    return GiftLiveStreamModel(
      id: id ?? this.id,
      iconPath: iconPath ?? this.iconPath,
      name: name ?? this.name,
      point: point ?? this.point,
      effectType: effectType ?? this.effectType,
      effectContent: effectContent ?? this.effectContent,
      effectPath: effectPath ?? this.effectPath,
    );
  }

  factory GiftLiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$GiftLiveStreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftLiveStreamModelToJson(this);
}
