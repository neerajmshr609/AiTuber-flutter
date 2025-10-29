// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response.conversion.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseConversationModel _$ResponseConversationModelFromJson(
        Map<String, dynamic> json) =>
    ResponseConversationModel(
      id: json['id'] as int?,
      idol: json['idol'] == null
          ? null
          : IdolModel.fromJson(json['idol'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseConversationModelToJson(
        ResponseConversationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol': instance.idol,
    };
