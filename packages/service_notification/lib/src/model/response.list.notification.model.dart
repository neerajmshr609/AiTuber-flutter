// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.notification.model.g.dart';

@JsonSerializable()
class ResponseListNotificationModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final List<NoticationModel>? data;

  ResponseListNotificationModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListNotificationModel copyWith({
    String? status,
    String? message,
    List<NoticationModel>? data,
  }) {
    return ResponseListNotificationModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListNotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListNotificationModelToJson(this);
}
