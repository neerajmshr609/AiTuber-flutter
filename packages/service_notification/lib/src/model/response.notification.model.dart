// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.notification.model.g.dart';

@JsonSerializable()
class ResponseNotificationModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final NoticationModel? data;

  ResponseNotificationModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseNotificationModel copyWith({
    String? status,
    String? message,
    NoticationModel? data,
  }) {
    return ResponseNotificationModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseNotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseNotificationModelToJson(this);
}
