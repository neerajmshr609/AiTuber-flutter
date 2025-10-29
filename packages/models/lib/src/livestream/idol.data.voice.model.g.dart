// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'idol.data.voice.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdolDataVoiceModel _$IdolDataVoiceModelFromJson(Map<String, dynamic> json) =>
    IdolDataVoiceModel(
      currentMora: json['currentMora'] as String?,
      currentBackground: json['currentBackground'] as String?,
      motion: json['motion'] as String?,
      facial: json['facial'] as String?,
      currentTime: json['currentTime'] as int?,
      currentTimeVoice: json['currentTimeVoice'] as int?,
    );

Map<String, dynamic> _$IdolDataVoiceModelToJson(IdolDataVoiceModel instance) =>
    <String, dynamic>{
      'currentMora': instance.currentMora,
      'currentBackground': instance.currentBackground,
      'motion': instance.motion,
      'facial': instance.facial,
      'currentTime': instance.currentTime,
      'currentTimeVoice': instance.currentTimeVoice,
    };
