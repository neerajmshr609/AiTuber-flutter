// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'donate.live.stream.model.g.dart';

@JsonSerializable()
class DonateLiveStreamModel {
  final String? name;
  final int? point;
    final String? id;
  final String? createTime;
  final String? createId;
  DonateLiveStreamModel(
    this.name,
    this.point,
    this.id,
    this.createTime,
    this.createId,
  );
  factory DonateLiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$DonateLiveStreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$DonateLiveStreamModelToJson(this);

  DonateLiveStreamModel copyWith({
    String? name,
    int? point,
    String? id,
    String? createTime,
    String? createId,
  }) {
    return DonateLiveStreamModel(
      name ?? this.name,
      point ?? this.point,
      id ?? this.id,
      createTime ?? this.createTime,
      createId ?? this.createId,
    );
  }
}
