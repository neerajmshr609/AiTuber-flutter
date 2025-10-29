// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'livestream.schedule.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LivestreamScheduleModel _$LivestreamScheduleModelFromJson(
        Map<String, dynamic> json) =>
    LivestreamScheduleModel(
      id: json['id'] as String?,
      idolName: json['idol_name'] as String?,
      roomId: json['room_id'] as int?,
      thumbnail: json['thumbnail'] as String?,
      timeSlot: json['time_slot'] as String?,
      startTime: json['start_time'] as String?,
      title: json['title'] as String?,
      content: json['content'] as String?,
      status: $enumDecodeNullable(
          _$LivestreamScheduleStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$LivestreamScheduleModelToJson(
        LivestreamScheduleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol_name': instance.idolName,
      'room_id': instance.roomId,
      'thumbnail': instance.thumbnail,
      'time_slot': instance.timeSlot,
      'start_time': instance.startTime,
      'title': instance.title,
      'content': instance.content,
      'status': _$LivestreamScheduleStatusEnumMap[instance.status],
    };

const _$LivestreamScheduleStatusEnumMap = {
  LivestreamScheduleStatus.livestreamed: 'livestreamed',
  LivestreamScheduleStatus.livestreaming: 'livestreaming',
  LivestreamScheduleStatus.notLivestreamedYet: 'notLivestreamedYet',
};
