// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class IdolCubitState extends Equatable {
  final Map<dynamic, dynamic>? moras;
  final Map<dynamic, dynamic>? params;
  final IdolDataVoiceModel idolData;
  final IdolCubitStatus status;
  final int currentTimeVoice;
  final String linkVoice;

  const IdolCubitState({
    this.moras,
    this.params,
    this.idolData = const IdolDataVoiceModel(),
    this.status = IdolCubitStatus.initial,
    this.currentTimeVoice = 0,
    this.linkVoice = '',
  });

  IdolCubitState copyWith({
    Map<dynamic, dynamic>? moras,
    Map<dynamic, dynamic>? params,
    IdolDataVoiceModel? idolData,
    IdolCubitStatus? status,
    int? currentTimeVoice,
    String? linkVoice,
  }) {
    return IdolCubitState(
      moras: moras ?? this.moras,
      params: params ?? this.params,
      idolData: idolData ?? this.idolData,
      status: status ?? this.status,
      currentTimeVoice: currentTimeVoice ?? this.currentTimeVoice,
      linkVoice: linkVoice ?? this.linkVoice,
    );
  }

  @override
  List<Object?> get props {
    return [
      moras,
      params,
      idolData,
      status,
      currentTimeVoice,
      linkVoice,
    ];
  }
}

enum IdolCubitStatus {
  initial,
  success,
  startPlaying,
  playing,
  playingBeforeSeek,
  endPlaying
}
