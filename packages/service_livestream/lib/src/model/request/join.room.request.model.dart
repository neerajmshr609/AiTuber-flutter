// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'join.room.request.model.g.dart';

@JsonSerializable(explicitToJson: true)
class JoinRoomRequestModel {
  @JsonKey(name: 'room_participant')
  final JoinRoomRequestDetailModel? roomParticipant;
 
  JoinRoomRequestModel({
    this.roomParticipant,
  });

  JoinRoomRequestModel copyWith({
    JoinRoomRequestDetailModel? roomParticipant,
  }) {
    return JoinRoomRequestModel(
      roomParticipant: roomParticipant ?? this.roomParticipant,
    );
  }

  factory JoinRoomRequestModel.fromJson(Map<String, dynamic> json) =>
      _$JoinRoomRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$JoinRoomRequestModelToJson(this);
}

@JsonSerializable()
class JoinRoomRequestDetailModel {
  @JsonKey(name: 'room_id')
  final int? roomId;
  @JsonKey(name: 'user_id')
  final int? userId;
 
  JoinRoomRequestDetailModel({
    this.roomId,
    this.userId,
  });

  JoinRoomRequestDetailModel copyWith({
    int? roomId,
    int? userId,
  }) {
    return JoinRoomRequestDetailModel(
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
    );
  }

  factory JoinRoomRequestDetailModel.fromJson(Map<String, dynamic> json) =>
      _$JoinRoomRequestDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$JoinRoomRequestDetailModelToJson(this);
}
