// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';
part 'response.list.conversion.model.g.dart';

@JsonSerializable()
class ResponseListConversationModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<ConversationModel>? data;
  ResponseListConversationModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListConversationModel copyWith({
    String? status,
    String? message,
    List<ConversationModel>? data,
  }) {
    return ResponseListConversationModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListConversationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListConversationModelToJson(this);
}
