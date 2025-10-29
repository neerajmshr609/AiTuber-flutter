// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'idol.response.data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdolResponseDataModel _$IdolResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    IdolResponseDataModel(
      id: json['id'] as int?,
      idolName: json['idol_name'] as String?,
      avatarPath: json['avatar_path'] as String?,
      point: json['point'] as String?,
      likeCount: json['like_count'] as int?,
      audienceJoinTime: json['audience_join_time'] as int?,
      totalPoint: json['total_point'] as String?,
      createAt: json['created_at'] as String?,
      updateAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$IdolResponseDataModelToJson(
        IdolResponseDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol_name': instance.idolName,
      'avatar_path': instance.avatarPath,
      'point': instance.point,
      'like_count': instance.likeCount,
      'audience_join_time': instance.audienceJoinTime,
      'total_point': instance.totalPoint,
      'created_at': instance.createAt,
      'updated_at': instance.updateAt,
    };
