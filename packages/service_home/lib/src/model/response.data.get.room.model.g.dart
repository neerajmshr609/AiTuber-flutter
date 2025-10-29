// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.data.get.room.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseDataGetRoomModel _$ResponseDataGetRoomModelFromJson(
        Map<String, dynamic> json) =>
    ResponseDataGetRoomModel(
      data: json['data'] == null
          ? null
          : RoomModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseDataGetRoomModelToJson(
        ResponseDataGetRoomModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
    };
