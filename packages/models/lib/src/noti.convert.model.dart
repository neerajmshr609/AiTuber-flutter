// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'noti.convert.model.g.dart';

@JsonSerializable()
class NotiConvertModel {
  @JsonKey(name: 'type')
  final String? type;
  @JsonKey(name: 'data')
  final String? data;
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'badge')
  final String? badge;

  NotiConvertModel({
    this.type,
    this.data,
    this.id,
    this.badge,
  });

  factory NotiConvertModel.fromJson(Map<String, dynamic> json) =>
      _$NotiConvertModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotiConvertModelToJson(this);
  NotiConvertModel copyWith({
    String? type,
    String? data,
    String? id,
    String? badge,
  }) {
    return NotiConvertModel(
      type: type ?? this.type,
      data: data ?? this.data,
      id: id ?? this.id,
      badge: badge ?? this.badge,
    );
  }
}
