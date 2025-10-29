// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.list.bonus.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseListBonusModel _$ResponseListBonusModelFromJson(
        Map<String, dynamic> json) =>
    ResponseListBonusModel(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BonusModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ResponseListBonusModelToJson(
        ResponseListBonusModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };
