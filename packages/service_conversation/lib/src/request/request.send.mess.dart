// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'request.send.mess.g.dart';

@JsonSerializable()
class RequestSendMessModel {
  @JsonKey(name: 'conversation_id')
  final int? conversationId;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'type')
  final String? type;
  @JsonKey(name: 'path')
  final String? path;
  @JsonKey(name: 'file_name')
  final String? fileName;

  RequestSendMessModel({
    this.conversationId,
    this.message,
    this.type,
    this.path,
    this.fileName,
  });

  factory RequestSendMessModel.fromJson(Map<String, dynamic> json) =>
      _$RequestSendMessModelFromJson(json);

  Map<String, dynamic> toJson() => _$RequestSendMessModelToJson(this);


  RequestSendMessModel copyWith({
    int? conversationId,
    String? message,
    String? type,
    String? path,
    String? fileName,
  }) {
    return RequestSendMessModel(
      conversationId: conversationId ?? this.conversationId,
      message: message ?? this.message,
      type: type ?? this.type,
      path: path ?? this.path,
      fileName: fileName ?? this.fileName,
    );
  }
}
