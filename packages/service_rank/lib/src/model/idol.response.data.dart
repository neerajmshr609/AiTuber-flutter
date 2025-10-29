// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'idol.response.data.g.dart';

@JsonSerializable()
class IdolResponseDataModel {
  final int? id;
  @JsonKey(name: 'idol_name')
  final String? idolName;
  @JsonKey(name: 'avatar_path')
  final String? avatarPath;
  final String? point;
  @JsonKey(name: 'like_count')
  final int? likeCount;
  @JsonKey(name: 'audience_join_time')
  final int? audienceJoinTime;
  @JsonKey(name: 'total_point')
  final String? totalPoint;
  @JsonKey(name: 'created_at')
  final String? createAt;
  @JsonKey(name: 'updated_at')
  final String? updateAt;
  IdolResponseDataModel({
    this.id,
    this.idolName,
    this.avatarPath,
    this.point,
    this.likeCount,
    this.audienceJoinTime,
    this.totalPoint,
    this.createAt,
    this.updateAt,
  });

  IdolResponseDataModel copyWith({
    int? id,
    String? idolName,
    String? avatarPath,
    String? point,
    int? likeCount,
    String? totalPoint,
    int? audienceJoinTime,
    String? createAt,
    String? updateAt,
  }) {
    return IdolResponseDataModel(
      id: id ?? this.id,
      idolName: idolName ?? this.idolName,
      avatarPath: avatarPath ?? this.avatarPath,
      point: point ?? this.point,
      likeCount: likeCount ?? this.likeCount,
      audienceJoinTime: audienceJoinTime ?? this.audienceJoinTime,
      totalPoint: totalPoint ?? this.totalPoint,
      createAt: createAt ?? this.createAt,
      updateAt: updateAt ?? this.updateAt,
    );
  }

  IdolModel toIdolModel() {
    return IdolModel(
        avatarPath: avatarPath,
        id: id,
        idolName: idolName,
        totalPoint: double.tryParse(totalPoint ?? "") ?? 0);
  }

  factory IdolResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$IdolResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdolResponseDataModelToJson(this);
}
