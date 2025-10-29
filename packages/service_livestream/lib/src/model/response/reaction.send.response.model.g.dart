// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction.send.response.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionSendResponseModel _$ReactionSendResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReactionSendResponseModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ReactionSendModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReactionSendResponseModelToJson(
        ReactionSendResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ReactionSendModel _$ReactionSendModelFromJson(Map<String, dynamic> json) =>
    ReactionSendModel(
      id: json['id'] as int?,
      roomId: json['room_id'] as int?,
      createId: json['user_id'] as int?,
      createAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$ReactionSendModelToJson(ReactionSendModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'user_id': instance.createId,
      'created_at': instance.createAt,
    };
