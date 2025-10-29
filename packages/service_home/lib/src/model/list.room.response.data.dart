// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:service_home/src/model/list.room.response.dart';

part 'list.room.response.data.g.dart';

@JsonSerializable(explicitToJson: true)
class ListRoomResponseDataModel {
  final String? status;
  final String? message;
  final ListRoomResponseModel? data;
  ListRoomResponseDataModel({
    this.status,
    this.message,
    this.data,
  });

  ListRoomResponseDataModel copyWith({
    String? status,
    String? message,
    ListRoomResponseModel? data,
  }) {
    return ListRoomResponseDataModel(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  factory ListRoomResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$ListRoomResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListRoomResponseDataModelToJson(this);
}
