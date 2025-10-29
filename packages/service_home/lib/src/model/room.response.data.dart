// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'room.response.data.g.dart';

@JsonSerializable()
class RoomResponseDataModel {
  final int? id;
  @JsonKey(name: 'idol_id')
  final int? idolId;
  @JsonKey(name: 'idol_name')
  final String? idolName;
  @JsonKey(name: 'idol_code')
  final String? idolCode;
  @JsonKey(name: 'thumbnail')
  final String? thumbnail;
  @JsonKey(name: 'avatar_path')
  final String? avatarPath;
  @JsonKey(name: 'background_path')
  final String? backgroundPath;
  final int? point;
  @JsonKey(name: 'like_count')
  final int? likeCount;
  @JsonKey(name: 'audience_join_time')
  final int? audienceJoinTime;
  @JsonKey(name: 'created_at')
  final String? createAt;
  @JsonKey(name: 'updated_at')
  final String? updateAt;
  @JsonKey(name: 'follower_count')
  final int? followerCount;
  RoomResponseDataModel({
    this.id,
    this.idolId,
    this.idolName,
    this.idolCode,
    this.thumbnail,
    this.avatarPath,
    this.backgroundPath,
    this.point,
    this.likeCount,
    this.audienceJoinTime,
    this.createAt,
    this.updateAt,
    this.followerCount,
  });

  RoomResponseDataModel copyWith({
    int? id,
    int? idolId,
    String? idolName,
    String? idolCode,
    String? thumbnail,
    String? avatarPath,
    String? backgroundPath,
    int? point,
    int? likeCount,
    int? audienceJoinTime,
    String? createAt,
    String? updateAt,
    int? followerCount,
  }) {
    return RoomResponseDataModel(
      id: id ?? this.id,
      idolId: idolId ?? this.idolId,
      idolName: idolName ?? this.idolName,
      idolCode: idolCode ?? this.idolCode,
      thumbnail: thumbnail ?? this.thumbnail,
      avatarPath: avatarPath ?? this.avatarPath,
      backgroundPath: backgroundPath ?? this.backgroundPath,
      point: point ?? this.point,
      likeCount: likeCount ?? this.likeCount,
      audienceJoinTime: audienceJoinTime ?? this.audienceJoinTime,
      createAt: createAt ?? this.createAt,
      updateAt: updateAt ?? this.updateAt,
      followerCount: followerCount ?? this.followerCount,
    );
  }

  RoomModel toRoomlModel() {
    return RoomModel(
        avatarPath: avatarPath,
        id: id,
        idolName: idolName,
        idolId: idolId,
        thumbnail: thumbnail,
        idolCode: idolCode,
        backgroundPath: backgroundPath,
        followerCount: followerCount);
  }

  factory RoomResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$RoomResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoomResponseDataModelToJson(this);
}
