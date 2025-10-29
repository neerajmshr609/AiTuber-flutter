// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'idol.play.voice.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IdolPlayVoiceModel _$IdolPlayVoiceModelFromJson(Map<String, dynamic> json) =>
    IdolPlayVoiceModel(
      moras: (json['moras'] as List<dynamic>?)
          ?.map((e) => MoraModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      audio: json['audio'] == null
          ? null
          : IdolPlayAudioModel.fromJson(json['audio'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$IdolPlayVoiceModelToJson(IdolPlayVoiceModel instance) =>
    <String, dynamic>{
      'moras': instance.moras?.map((e) => e.toJson()).toList(),
      'audio': instance.audio?.toJson(),
    };

IdolPlayAudioModel _$IdolPlayAudioModelFromJson(Map<String, dynamic> json) =>
    IdolPlayAudioModel(
      data: (json['data'] as List<dynamic>?)?.map((e) => e as int).toList(),
    );

Map<String, dynamic> _$IdolPlayAudioModelToJson(IdolPlayAudioModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

MoraModel _$MoraModelFromJson(Map<String, dynamic> json) => MoraModel(
      text: json['text'] as String?,
      consonant: json['consonant'] as String?,
      consonantLength: (json['consonant_length'] as num?)?.toDouble(),
      vowel: json['vowel'] as String?,
      vowelLength: (json['vowel_length'] as num?)?.toDouble(),
      pitch: (json['pitch'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$MoraModelToJson(MoraModel instance) => <String, dynamic>{
      'text': instance.text,
      'consonant': instance.consonant,
      'consonant_length': instance.consonantLength,
      'vowel': instance.vowel,
      'vowel_length': instance.vowelLength,
      'pitch': instance.pitch,
    };
