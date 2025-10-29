// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.conect.sns.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListConectSnsModel _$ResponseListConectSnsModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListConectSnsModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ConectSnsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseListConectSnsModelToJson(
        ResponseListConectSnsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
