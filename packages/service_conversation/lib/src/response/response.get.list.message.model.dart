// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';
part 'response.get.list.message.model.g.dart';

@JsonSerializable()
class ResponseGetListMessageModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<MessageModel> data;
  ResponseGetListMessageModel({
    this.status,
    this.message,
    required this.data,
  });

  ResponseGetListMessageModel copyWith({
    String? status,
    String? message,
    List<MessageModel> ? data,
  }) {
    return ResponseGetListMessageModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

    factory ResponseGetListMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseGetListMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseGetListMessageModelToJson(this);



}
