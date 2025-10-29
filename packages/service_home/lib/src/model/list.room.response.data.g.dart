// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list.room.response.data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListRoomResponseDataModel _$ListRoomResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    ListRoomResponseDataModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ListRoomResponseModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ListRoomResponseDataModelToJson(
        ListRoomResponseDataModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
