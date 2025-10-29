// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';

part 'message.model.g.dart';

@JsonSerializable()
class MessageModel {
  final int? id;
  final String? message;
  final MessageType? type;
  final String? linkFile;
  final String? createTime;
  final String? fileName;
  final int? createUserId;
  final String? createUserImage;
  final int? userCallId;
  final int? userReceiveId;
  final int? totalTimeInMiliseconds;
  @JsonKey(name: 'sent_by')
  final MessageSendBy? sendBy;

  String get trueLink {
    if (linkFile?.contains('http') ?? false) {
      return linkFile!;
    } else {
      return '$host/readfile?fileName=$fileName';
    }
  }

  MessageModel({
    this.id,
    this.message,
    this.type,
    this.linkFile,
    this.createTime,
    this.fileName,
    this.createUserId,
    this.createUserImage,
    this.userCallId,
    this.userReceiveId,
    this.totalTimeInMiliseconds,
    this.sendBy,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);

  MessageModel copyWith({
    int? id,
    String? message,
    MessageType? type,
    String? linkFile,
    String? createTime,
    String? fileName,
    int? createUserId,
    String? createUserImage,
    int? userCallId,
    int? userReceiveId,
    int? totalTimeInMiliseconds,
    MessageSendBy? sentBy,
  }) {
    return MessageModel(
      id: id ?? this.id,
      message: message ?? this.message,
      type: type ?? this.type,
      linkFile: linkFile ?? this.linkFile,
      createTime: createTime ?? this.createTime,
      fileName: fileName ?? this.fileName,
      createUserId: createUserId ?? this.createUserId,
      createUserImage: createUserImage ?? this.createUserImage,
      userCallId: userCallId ?? this.userCallId,
      userReceiveId: userReceiveId ?? this.userReceiveId,
      totalTimeInMiliseconds:
          totalTimeInMiliseconds ?? this.totalTimeInMiliseconds,
      sendBy: sentBy ?? this.sendBy,
    );
  }
}
