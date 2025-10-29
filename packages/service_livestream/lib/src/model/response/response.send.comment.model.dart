// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.send.comment.model.g.dart';

@JsonSerializable()
class ResponseSendCommentModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  final CommentLiveStreamModel? data;

  ResponseSendCommentModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseSendCommentModel copyWith({
    String? status,
    String? message,
    CommentLiveStreamModel? data,
  }) {
    return ResponseSendCommentModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseSendCommentModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseSendCommentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseSendCommentModelToJson(this);
}
