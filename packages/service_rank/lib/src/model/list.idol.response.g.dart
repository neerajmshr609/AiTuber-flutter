// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list.idol.response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListIdolResponseModel _$ListIdolResponseModelFromJson(
        Map<String, dynamic> json) =>
    ListIdolResponseModel(
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => IdolResponseDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListIdolResponseModelToJson(
        ListIdolResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
