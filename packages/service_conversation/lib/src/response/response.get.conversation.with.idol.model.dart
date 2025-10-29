// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';
part 'response.get.conversation.with.idol.model.g.dart';

@JsonSerializable()
class ResponseGetConversationWithIdolModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final ConversationModel? data;
  ResponseGetConversationWithIdolModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseGetConversationWithIdolModel copyWith({
    String? status,
    String? message,
    ConversationModel? data,
  }) {
    return ResponseGetConversationWithIdolModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

    factory ResponseGetConversationWithIdolModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseGetConversationWithIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseGetConversationWithIdolModelToJson(this);



}
