// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.comment.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseListCommentModel {
  final String? status;
  final String? message;
  final List<ResponseCommentModel>? data;
  ResponseListCommentModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListCommentModel copyWith({
    String? status,
    String? message,
    List<ResponseCommentModel>? data,
  }) {
    return ResponseListCommentModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListCommentModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListCommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListCommentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ResponseCommentModel {
  @JsonKey(name: 'avartar_path')
  final String? avarPath;
  @JsonKey(name: 'user_name')
  final String? name;
  final String? comment;
  final int? id;
  final String? createTime;
  final int? createId;
  @JsonKey(name: 'type')
  final TypeComment? type;
  ResponseCommentModel({
    this.avarPath,
    this.name,
    this.comment,
    this.id,
    this.createTime,
    this.createId,
    this.type,
  });

  ResponseCommentModel copyWith({
    String? avarPath,
    String? name,
    String? comment,
    int? id,
    String? createTime,
    int? createId,
    TypeComment? type,
  }) {
    return ResponseCommentModel(
      avarPath: avarPath ?? this.avarPath,
      name: name ?? this.name,
      comment: comment ?? this.comment,
      id: id ?? this.id,
      createTime: createTime ?? this.createTime,
      createId: createId ?? this.createId,
      type: type ?? this.type,
    );
  }

  CommentLiveStreamModel toCommentModel() {
    return CommentLiveStreamModel(
      avarPath,
      name,
      comment,
      id,
      createTime,
      createId,
      type,
    );
  }

  factory ResponseCommentModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseCommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCommentModelToJson(this);
}
