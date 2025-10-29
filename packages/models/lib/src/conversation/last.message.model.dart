// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'last.message.model.g.dart';

@JsonSerializable()
class LastMessageModel {
  @JsonKey(name: 'id  ')
  final int? id;
  @JsonKey(name: 'conversation_id')
  final int? conversationId;
  @JsonKey(name: 'message_content')
  final String? messageContent;
  @JsonKey(name: 'message_type')
  final String? messageType;
  @JsonKey(name: 'path')
  final String? path;
  @JsonKey(name: 'file_name')
  final String? fileName;
  @JsonKey(name: 'sent_by')
  final String? sentBy;
  @JsonKey(name: 'seen')
  final bool? seen;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  LastMessageModel({
    this.id,
    this.conversationId,
    this.messageContent,
    this.messageType,
    this.path,
    this.fileName,
    this.seen,
    this.sentBy,
    this.createdAt,
    this.updatedAt,
  });

  LastMessageModel copyWith({
    int? id,
    int? conversationId,
    String? messageContent,
    String? messageType,
    String? path,
    String? fileName,
    String? sentBy,
    bool? seen,
    String? createdAt,
    String? updatedAt,
  }) {
    return LastMessageModel(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      messageContent: messageContent ?? this.messageContent,
      messageType: messageType ?? this.messageType,
      path: path ?? this.path,
      fileName: fileName ?? this.fileName,
      sentBy: sentBy ?? this.sentBy,
      seen: seen ?? this.seen,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory LastMessageModel.fromJson(Map<String, dynamic> json) =>
      _$LastMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$LastMessageModelToJson(this);
}
