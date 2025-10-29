// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:service_home/src/model/response.data.get.room.model.dart';

part 'response.get.room.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseGetRoomModel {
  final String? status;
  final String? message;
  final ResponseDataGetRoomModel? data;
  ResponseGetRoomModel({
    this.status,
    this.message,
    this.data,
  });

  ResponseGetRoomModel copyWith({
    String? status,
    String? message,
    ResponseDataGetRoomModel? data,
  }) {
    return ResponseGetRoomModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ResponseGetRoomModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseGetRoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseGetRoomModelToJson(this);
}
