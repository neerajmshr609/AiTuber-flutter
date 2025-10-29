// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'join.room.response.model.g.dart';

@JsonSerializable()
class JoinRoomResponseModel {
  final int? id;
  @JsonKey(name: 'room_id')
  final int? roomId;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? status;
  final int? joinTime;
 
  JoinRoomResponseModel({
    this.id,
    this.roomId,
    this.userId,
    this.status,
    this.joinTime,
  });

  JoinRoomResponseModel copyWith({
    int? id,
    int? roomId,
    int? userId,
    String? status,
    int? joinTime,
  }) {
    return JoinRoomResponseModel(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      joinTime: joinTime ?? this.joinTime,
    );
  }

  factory JoinRoomResponseModel.fromJson(Map<String, dynamic> json) =>
      _$JoinRoomResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$JoinRoomResponseModelToJson(this);
}