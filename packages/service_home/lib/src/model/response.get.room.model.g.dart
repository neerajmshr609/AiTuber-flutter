// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.get.room.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseGetRoomModel _$ResponseGetRoomModelFromJson(
        Map<String, dynamic> json) =>
    ResponseGetRoomModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ResponseDataGetRoomModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseGetRoomModelToJson(
        ResponseGetRoomModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
