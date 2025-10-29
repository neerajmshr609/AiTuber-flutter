// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'room.response.data.dart';

part 'list.room.response.g.dart';

@JsonSerializable()
class ListRoomResponseModel {
  final List<RoomResponseDataModel>? data;
  ListRoomResponseModel({
    this.data,
  });

  ListRoomResponseModel copyWith({
    List<RoomResponseDataModel>? data,
  }) {
    return ListRoomResponseModel(
      data: data ?? this.data,
    );
  }

  factory ListRoomResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ListRoomResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListRoomResponseModelToJson(this);
}
