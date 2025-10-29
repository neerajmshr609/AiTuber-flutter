// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'idol.model.g.dart';

@JsonSerializable()
class IdolModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'idol_name')
  final String? idolName;
  @JsonKey(name: 'avatar_path')
  final String? avatarPath;
  @JsonKey(name: 'point')
  final String? point;
  @JsonKey(name: 'idol_code')
  final String? idolCode;
  @JsonKey(name: 'like_count')
  final int? likeCount;
  @JsonKey(name: 'total_point')
  final double? totalPoint;
  final int? rank;
  @JsonKey(name: 'followed')
  final bool? followed;
  final int? followerCount;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'thumbnail')
  final String? thumbnail;
    @JsonKey(name: 'background_path')
  final String? backgroundPath;
  IdolModel({
    this.id,
    this.idolName,
    this.avatarPath,
    this.point,
    this.idolCode,
    this.likeCount,
    this.totalPoint,
    this.rank,
    this.followed,
    this.followerCount,
    this.content,
    this.thumbnail,
    this.backgroundPath,
  });

  IdolType get idolType => IdolType.values.firstWhere(
        (element) => element.name == idolCode,
        orElse: () => IdolType.senaSaotome,
      );

  IdolModel copyWith({
    int? id,
    String? idolName,
    String? avatarPath,
    String? point,
    String? idolCode,
    int? likeCount,
    double? totalPoint,
    int? rank,
    bool? followed,
    int? followerCount,
    String? content,
    String? thumbnail,
    String? backgroundPath,
  }) {
    return IdolModel(
      id: id ?? this.id,
      idolName: idolName ?? this.idolName,
      avatarPath: avatarPath ?? this.avatarPath,
      point: point ?? this.point,
      idolCode: idolCode ?? this.idolCode,
      likeCount: likeCount ?? this.likeCount,
      totalPoint: totalPoint ?? this.totalPoint,
      rank: rank ?? this.rank,
      followed: followed ?? this.followed,
      followerCount: followerCount ?? this.followerCount,
      content: content ?? this.content,
      thumbnail: thumbnail ?? this.thumbnail,
      backgroundPath: backgroundPath ?? this.backgroundPath,
    );
  }

  factory IdolModel.fromJson(Map<String, dynamic> json) =>
      _$IdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdolModelToJson(this);
}

enum IdolType {
  senaSaotome('Sena_Saotome'),
  yuiSaionji('Yui_Saionji');

  const IdolType(this.text);

  final String text;
}
