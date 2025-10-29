// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomModel _$RoomModelFromJson(Map<String, dynamic> json) => RoomModel(
      id: json['id'] as int?,
      idolId: json['idol_id'] as int?,
      idolName: json['idol_name'] as String?,
      thumbnail: json['thumbnail'] as String?,
      idolCode: json['idol_code'] as String?,
      avatarPath: json['avatar_path'] as String?,
      followerCount: json['follower_count'] as int?,
      idolData: json['idol'] == null
          ? null
          : IdolModel.fromJson(json['idol'] as Map<String, dynamic>),
      content: json['content'] as String?,
      backgroundPath: json['background_path'] as String?,
      roomStatus: $enumDecodeNullable(_$RoomStatusEnumMap, json['room_status']),
    );

Map<String, dynamic> _$RoomModelToJson(RoomModel instance) => <String, dynamic>{
      'id': instance.id,
      'idol_id': instance.idolId,
      'idol_name': instance.idolName,
      'thumbnail': instance.thumbnail,
      'idol_code': instance.idolCode,
      'avatar_path': instance.avatarPath,
      'follower_count': instance.followerCount,
      'idol': instance.idolData?.toJson(),
      'content': instance.content,
      'background_path': instance.backgroundPath,
      'room_status': _$RoomStatusEnumMap[instance.roomStatus],
    };

const _$RoomStatusEnumMap = {
  RoomStatus.open: 'open',
  RoomStatus.close: 'close',
};
