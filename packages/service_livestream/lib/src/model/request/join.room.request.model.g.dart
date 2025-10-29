// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join.room.request.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinRoomRequestModel _$JoinRoomRequestModelFromJson(
        Map<String, dynamic> json) =>
    JoinRoomRequestModel(
      roomParticipant: json['room_participant'] == null
          ? null
          : JoinRoomRequestDetailModel.fromJson(
              json['room_participant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JoinRoomRequestModelToJson(
        JoinRoomRequestModel instance) =>
    <String, dynamic>{
      'room_participant': instance.roomParticipant?.toJson(),
    };

JoinRoomRequestDetailModel _$JoinRoomRequestDetailModelFromJson(
        Map<String, dynamic> json) =>
    JoinRoomRequestDetailModel(
      roomId: json['room_id'] as int?,
      userId: json['user_id'] as int?,
    );

Map<String, dynamic> _$JoinRoomRequestDetailModelToJson(
        JoinRoomRequestDetailModel instance) =>
    <String, dynamic>{
      'room_id': instance.roomId,
      'user_id': instance.userId,
    };
