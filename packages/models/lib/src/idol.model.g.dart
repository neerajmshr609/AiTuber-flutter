// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdolModel _$IdolModelFromJson(Map<String, dynamic> json) => IdolModel(
      id: json['id'] as int?,
      idolName: json['idol_name'] as String?,
      avatarPath: json['avatar_path'] as String?,
      point: json['point'] as String?,
      idolCode: json['idol_code'] as String?,
      likeCount: json['like_count'] as int?,
      totalPoint: (json['total_point'] as num?)?.toDouble(),
      rank: json['rank'] as int?,
      followed: json['followed'] as bool?,
      followerCount: json['followerCount'] as int?,
      content: json['content'] as String?,
      thumbnail: json['thumbnail'] as String?,
      backgroundPath: json['background_path'] as String?,
    );

Map<String, dynamic> _$IdolModelToJson(IdolModel instance) => <String, dynamic>{
      'id': instance.id,
      'idol_name': instance.idolName,
      'avatar_path': instance.avatarPath,
      'point': instance.point,
      'idol_code': instance.idolCode,
      'like_count': instance.likeCount,
      'total_point': instance.totalPoint,
      'rank': instance.rank,
      'followed': instance.followed,
      'followerCount': instance.followerCount,
      'content': instance.content,
      'thumbnail': instance.thumbnail,
      'background_path': instance.backgroundPath,
    };
