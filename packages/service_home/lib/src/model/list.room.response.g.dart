// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list.room.response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListRoomResponseModel _$ListRoomResponseModelFromJson(
        Map<String, dynamic> json) =>
    ListRoomResponseModel(
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => RoomResponseDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListRoomResponseModelToJson(
        ListRoomResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
