// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join.room.response.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinRoomResponseModel _$JoinRoomResponseModelFromJson(
        Map<String, dynamic> json) =>
    JoinRoomResponseModel(
      id: json['id'] as int?,
      roomId: json['room_id'] as int?,
      userId: json['user_id'] as int?,
      status: json['status'] as String?,
      joinTime: json['joinTime'] as int?,
    );

Map<String, dynamic> _$JoinRoomResponseModelToJson(
        JoinRoomResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'user_id': instance.userId,
      'status': instance.status,
      'joinTime': instance.joinTime,
    };
