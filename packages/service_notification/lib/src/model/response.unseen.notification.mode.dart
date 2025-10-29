// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.unseen.notification.mode.g.dart';

@JsonSerializable()
class ResponseUnSeenNotificationModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final UnSeenNoticationModel? data;

  ResponseUnSeenNotificationModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseUnSeenNotificationModel copyWith({
    String? status,
    String? message,
    UnSeenNoticationModel? data,
  }) {
    return ResponseUnSeenNotificationModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseUnSeenNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseUnSeenNotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseUnSeenNotificationModelToJson(this);
}
