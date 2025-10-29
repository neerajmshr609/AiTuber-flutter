// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'idol.play.voice.model.g.dart';

@JsonSerializable(explicitToJson: true)
class IdolPlayVoiceModel {
  final List<MoraModel>? moras;
  final IdolPlayAudioModel? audio;

  IdolPlayVoiceModel({
    this.moras,
    this.audio,
  });

  IdolPlayVoiceModel copyWith({
    List<MoraModel>? moras,
    IdolPlayAudioModel? audio,
  }) {
    return IdolPlayVoiceModel(
      moras: moras ?? this.moras,
      audio: audio ?? this.audio,
    );
  }

  factory IdolPlayVoiceModel.fromJson(Map<String, dynamic> json) =>
      _$IdolPlayVoiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdolPlayVoiceModelToJson(this);
}

@JsonSerializable()
class IdolPlayAudioModel {
  List<int>? data;
  IdolPlayAudioModel({
    this.data,
  });

  IdolPlayAudioModel copyWith({
    List<int>? data,
  }) {
    return IdolPlayAudioModel(
      data: data ?? this.data,
    );
  }

  factory IdolPlayAudioModel.fromJson(Map<String, dynamic> json) =>
      _$IdolPlayAudioModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdolPlayAudioModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MoraModel {
  final String? text;
  final String? consonant;
  @JsonKey(name: 'consonant_length')
  final double? consonantLength;
  final String? vowel;
  @JsonKey(name: 'vowel_length')
  final double? vowelLength;
  final double? pitch;
  MoraModel({
    this.text,
    this.consonant,
    this.consonantLength,
    this.vowel,
    this.vowelLength,
    this.pitch,
  });

 

  factory MoraModel.fromJson(Map<String, dynamic> json) =>
      _$MoraModelFromJson(json);

  Map<String, dynamic> toJson() => _$MoraModelToJson(this);

  MoraModel copyWith({
    String? text,
    String? consonant,
    double? consonantLength,
    String? vowel,
    double? vowelLength,
    double? pitch,
  }) {
    return MoraModel(
      text: text ?? this.text,
      consonant: consonant ?? this.consonant,
      consonantLength: consonantLength ?? this.consonantLength,
      vowel: vowel ?? this.vowel,
      vowelLength: vowelLength ?? this.vowelLength,
      pitch: pitch ?? this.pitch,
    );
  }
}

