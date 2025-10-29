// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'response.data.get.room.model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResponseDataGetRoomModel {
  final RoomModel? data;
  ResponseDataGetRoomModel({
    this.data,
  });

  ResponseDataGetRoomModel copyWith({
    RoomModel? data,
  }) {
    return ResponseDataGetRoomModel(
      data: data ?? this.data,
    );
  }

  factory ResponseDataGetRoomModel.fromJson(Map<String, dynamic> json) => _$ResponseDataGetRoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataGetRoomModelToJson(this);
}
