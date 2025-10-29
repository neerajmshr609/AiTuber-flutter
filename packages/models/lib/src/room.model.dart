// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/src/models.dart';

part 'room.model.g.dart';

@JsonSerializable(explicitToJson: true)
class RoomModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'idol_id')
  final int? idolId;
  @JsonKey(name: 'idol_name')
  final String? idolName;
  @JsonKey(name: 'thumbnail')
  final String? thumbnail;
  @JsonKey(name: 'idol_code')
  final String? idolCode;
  @JsonKey(name: 'avatar_path')
  final String? avatarPath;
  @JsonKey(name: 'follower_count')
  final int? followerCount;
  @JsonKey(name: 'idol')
  final IdolModel? idolData;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'background_path')
  final String? backgroundPath;
  @JsonKey(name: 'room_status')
  final RoomStatus? roomStatus;

  IdolModel get idol =>
      idolData ??
      IdolModel(
        id: idolId,
        idolName: idolName,
        avatarPath: avatarPath,
        idolCode: idolCode,
        followerCount: followerCount,
        content: content,
      );

  RoomModel({
    this.id,
    this.idolId,
    this.idolName,
    this.thumbnail,
    this.idolCode,
    this.avatarPath,
    this.followerCount,
    this.idolData,
    this.content,
    this.backgroundPath,
    this.roomStatus,
  });

  RoomModel copyWith({
    int? id,
    int? idolId,
    String? idolName,
    String? thumbnail,
    String? idolCode,
    String? avatarPath,
    int? followerCount,
    IdolModel? idolData,
    String? content,
    String? backgroundPath,
    RoomStatus? roomStatus,
  }) {
    return RoomModel(
      id: id ?? this.id,
      idolId: idolId ?? this.idolId,
      idolName: idolName ?? this.idolName,
      thumbnail: thumbnail ?? this.thumbnail,
      idolCode: idolCode ?? this.idolCode,
      avatarPath: avatarPath ?? this.avatarPath,
      followerCount: followerCount ?? this.followerCount,
      idolData: idolData ?? this.idolData,
      content: content ?? this.content,
      backgroundPath: backgroundPath ?? this.backgroundPath,
      roomStatus: roomStatus ?? this.roomStatus,
    );
  }

  factory RoomModel.fromJson(Map<String, dynamic> json) =>
      _$RoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoomModelToJson(this);

  Map<String, String> toJsonToShare() => <String, String>{
        'id': id.toString(),
        'idol_id': idolId.toString(),
       
      };

  factory RoomModel.fromJsonToShare(Map<String, String> json) => RoomModel(
        id: int.tryParse(json['id'] ?? ''),
        idolId: int.tryParse(json['idol_id'] ?? ''),
        idolName: json['idolname'],
        idolCode: json['idol_code'],
        avatarPath: json['avatar_path'],
        backgroundPath: json['background_path'],
        followerCount: int.tryParse(json['follower_count'] ?? ''),
      );

  factory RoomModel.fromJsonToNotification(Map<String, dynamic> json) => RoomModel(
        id: int.tryParse(json['id'].toString()),
        idolId: int.tryParse(json['idol_id'].toString()),
        idolName: json['idolname'].toString(),
        idolCode: json['idol_code'].toString(),
        avatarPath: json['avatar_path'].toString(),
        backgroundPath: json['background_path'].toString(),
        thumbnail: json['thumbnail'].toString(),
      );
}
