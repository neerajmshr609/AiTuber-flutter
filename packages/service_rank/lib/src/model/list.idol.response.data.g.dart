// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list.idol.response.data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListIdolResponseDataModel _$ListIdolResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    ListIdolResponseDataModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => IdolResponseDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListIdolResponseDataModelToJson(
        ListIdolResponseDataModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };
