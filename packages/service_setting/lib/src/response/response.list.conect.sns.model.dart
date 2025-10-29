// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.conect.sns.model.g.dart';

@JsonSerializable()
class ResponseListConectSnsModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<ConectSnsModel>? data;

  ResponseListConectSnsModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListConectSnsModel copyWith({
    String? status,
    String? message,
    List<ConectSnsModel>? data,
  }) {
    return ResponseListConectSnsModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListConectSnsModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListConectSnsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListConectSnsModelToJson(this);
}
