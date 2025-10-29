// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.follow.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListFollowModel _$ResponseListFollowModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListFollowModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => RoomModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListFollowModelToJson(
        ResponseListFollowModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
