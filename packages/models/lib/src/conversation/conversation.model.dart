// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'conversation.model.g.dart';

@JsonSerializable()
class ConversationModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'idol')
  final IdolModel? idol;
  @JsonKey(name: 'last_message')
  final LastMessageModel? lastMessage;
  @JsonKey(name: 'unseen_message')
  final int? unseenMessage;

  ConversationModel({
    this.id,
    this.idol,
    this.lastMessage,
    this.unseenMessage,
  });

  ConversationModel copyWith({
    int? id,
    IdolModel? idol,
    LastMessageModel? lastMessage,
    int? unseenMessage,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      idol: idol ?? this.idol,
      lastMessage: lastMessage ?? this.lastMessage,
      unseenMessage: unseenMessage ?? this.unseenMessage,
    );
  }

  factory ConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ConversationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationModelToJson(this);
}
