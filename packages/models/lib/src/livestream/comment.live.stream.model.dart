// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'comment.live.stream.model.g.dart';

@JsonSerializable(explicitToJson: true)
class CommentLiveStreamModel {
  @JsonKey(name: 'userAvatarPath')
  final String? avarPath;
  @JsonKey(name: 'userNickName')
  final String? name;
  final String? comment;
  final int? id;
  final String? createTime;
  final int? createId;
  @JsonKey(name: 'type')
  final TypeComment? type;

  CommentLiveStreamModel(
    this.avarPath,
    this.name,
    this.comment,
    this.id,
    this.createTime,
    this.createId,
    this.type,
  );
  factory CommentLiveStreamModel.fromJson(Map<String, dynamic> json) =>
      _$CommentLiveStreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommentLiveStreamModelToJson(this);

  CommentLiveStreamModel copyWith({
    String? avarPath,
    String? name,
    String? comment,
    int? id,
    String? createTime,
    int? createId,
    TypeComment? type,
  }) {
    return CommentLiveStreamModel(
      avarPath ?? this.avarPath,
      name ?? this.name,
      comment ?? this.comment,
      id ?? this.id,
      createTime ?? this.createTime,
      createId ?? this.createId,
      type ?? this.type,
    );
  }
}
