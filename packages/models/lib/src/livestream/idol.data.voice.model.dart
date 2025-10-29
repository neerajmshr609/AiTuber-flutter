// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'idol.data.voice.model.g.dart';

@JsonSerializable(explicitToJson: true)
class IdolDataVoiceModel {
  final String? currentMora;
  final String? currentBackground;
  final String? motion;
  final String? facial;
  final int? currentTime;
  final int? currentTimeVoice;
  const IdolDataVoiceModel({
    this.currentMora,
    this.currentBackground,
    this.motion,
    this.facial,
    this.currentTime,
    this.currentTimeVoice,
  });

  factory IdolDataVoiceModel.fromJson(Map<String, dynamic> json) =>
      _$IdolDataVoiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$IdolDataVoiceModelToJson(this);

  IdolDataVoiceModel copyWith({
    String? currentMora,
    String? currentBackground,
    String? motion,
    String? facial,
    int? currentTime,
    int? currentTimeVoice,
  }) {
    return IdolDataVoiceModel(
      currentMora: currentMora ?? this.currentMora,
      currentBackground: currentBackground ?? this.currentBackground,
      motion: motion ?? this.motion,
      facial: facial ?? this.facial,
      currentTime: currentTime ?? this.currentTime,
      currentTimeVoice: currentTimeVoice ?? this.currentTimeVoice,
    );
  }
}
