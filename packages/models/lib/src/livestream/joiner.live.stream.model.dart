// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'joiner.live.stream.model.g.dart';

@JsonSerializable()
class JoinerLiveStreamModel {
  @JsonKey(name: 'avatarPath')
  final String? avarPath;
  final String? name;
  final int? id;
  final String? createTime;
  final int? createId;
  JoinerLiveStreamModel(
    this.avarPath,
    this.name,
    this.id,
    this.createTime,
    this.createId,
  );

  factory JoinerLiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$JoinerLiveStreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$JoinerLiveStreamModelToJson(this);

  JoinerLiveStreamModel copyWith({
    String? avarPath,
    String? name,
    int? id,
    String? createTime,
    int? createId,
  }) {
    return JoinerLiveStreamModel(
      avarPath ?? this.avarPath,
      name ?? this.name,
      id ?? this.id,
      createTime ?? this.createTime,
      createId ?? this.createId,
    );
  }
}
