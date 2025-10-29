// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.response.data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomResponseDataModel _$RoomResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    RoomResponseDataModel(
      id: json['id'] as int?,
      idolId: json['idol_id'] as int?,
      idolName: json['idol_name'] as String?,
      idolCode: json['idol_code'] as String?,
      thumbnail: json['thumbnail'] as String?,
      avatarPath: json['avatar_path'] as String?,
      backgroundPath: json['background_path'] as String?,
      point: json['point'] as int?,
      likeCount: json['like_count'] as int?,
      audienceJoinTime: json['audience_join_time'] as int?,
      createAt: json['created_at'] as String?,
      updateAt: json['updated_at'] as String?,
      followerCount: json['follower_count'] as int?,
    );

Map<String, dynamic> _$RoomResponseDataModelToJson(
        RoomResponseDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol_id': instance.idolId,
      'idol_name': instance.idolName,
      'idol_code': instance.idolCode,
      'thumbnail': instance.thumbnail,
      'avatar_path': instance.avatarPath,
      'background_path': instance.backgroundPath,
      'point': instance.point,
      'like_count': instance.likeCount,
      'audience_join_time': instance.audienceJoinTime,
      'created_at': instance.createAt,
      'updated_at': instance.updateAt,
      'follower_count': instance.followerCount,
    };
