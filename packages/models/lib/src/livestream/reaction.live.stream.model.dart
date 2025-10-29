// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'reaction.live.stream.model.g.dart';

@JsonSerializable()
class ReactionLiveStreamModel {
  final String? icon;
  @JsonKey(name: 'reactionId')
  final int? id;
  final String? createTime;
  final int? createId;
  ReactionLiveStreamModel(
    this.icon,
    this.id,
    this.createTime,
    this.createId,
  );
  factory ReactionLiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$ReactionLiveStreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionLiveStreamModelToJson(this);

  ReactionLiveStreamModel copyWith({
    String? icon,
    int? id,
    String? createTime,
    int? createId,
  }) {
    return ReactionLiveStreamModel(
      icon ?? this.icon,
      id ?? this.id,
      createTime ?? this.createTime,
      createId ?? this.createId,
    );
  }
}
