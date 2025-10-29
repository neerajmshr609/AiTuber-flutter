// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'livestream.schedule.model.g.dart';

@JsonSerializable()
class LivestreamScheduleModel {
  @JsonKey(name: 'id')
  final String? id;
  @JsonKey(name: 'idol_name')
  final String? idolName;
  @JsonKey(name: 'room_id')
  final int? roomId;
  @JsonKey(name: 'thumbnail')
  final String? thumbnail;
  @JsonKey(name: 'time_slot')
  final String? timeSlot;
  @JsonKey(name: 'start_time')
  final String? startTime;
  @JsonKey(name: 'title')
  final String? title;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'status')
  final LivestreamScheduleStatus? status;

  LivestreamScheduleModel({
    this.id,
    this.idolName,
    this.roomId,
    this.thumbnail,
    this.timeSlot,
    this.startTime,
    this.title,
    this.content,
    this.status,
  });

  factory LivestreamScheduleModel.fromJson(Map<String, dynamic> json) => _$LivestreamScheduleModelFromJson(json);

  Map<String, dynamic> toJson() => _$LivestreamScheduleModelToJson(this);

  LivestreamScheduleModel copyWith({
    String? id,
    String? idolName,
    int? roomId,
    String? thumbnail,
    String? timeSlot,
    String? startTime,
    String? title,
    String? content,
    LivestreamScheduleStatus? status,
  }) {
    return LivestreamScheduleModel(
      id: id ?? this.id,
      idolName: idolName ?? this.idolName,
      roomId: roomId ?? this.roomId,
      thumbnail: thumbnail ?? this.thumbnail,
      timeSlot: timeSlot ?? this.timeSlot,
      startTime: startTime ?? this.startTime,
      title: title ?? this.title,
      content: content ?? this.content,
      status: status ?? this.status,
    );
  }
}

class MapDataQueryLivestreamSchedule<T> {
  List<LivestreamScheduleModel> data;
  T? startAfterDoc;
  T? endBeforeDoc;
  MapDataQueryLivestreamSchedule({required this.data, this.startAfterDoc, this.endBeforeDoc});
}
