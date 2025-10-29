// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationModel _$ConversationModelFromJson(Map<String, dynamic> json) =>
    ConversationModel(
      id: json['id'] as int?,
      idol: json['idol'] == null
          ? null
          : IdolModel.fromJson(json['idol'] as Map<String, dynamic>),
      lastMessage: json['last_message'] == null
          ? null
          : LastMessageModel.fromJson(
              json['last_message'] as Map<String, dynamic>),
      unseenMessage: json['unseen_message'] as int?,
    );

Map<String, dynamic> _$ConversationModelToJson(ConversationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol': instance.idol,
      'last_message': instance.lastMessage,
      'unseen_message': instance.unseenMessage,
    };
