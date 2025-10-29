// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.list.follow.model.g.dart';

@JsonSerializable()
class ResponseListFollowModel {
  final String? status;
  final String? message;
  final List<RoomModel>? data;
  ResponseListFollowModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseListFollowModel copyWith({
    String? status,
    String? message,
    List<RoomModel>? data,
  }) {
    return ResponseListFollowModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseListFollowModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseListFollowModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseListFollowModelToJson(this);
}
