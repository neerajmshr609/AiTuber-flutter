// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'package:sound_mode/sound_mode.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sound_mode/utils/ringer_mode_statuses.dart';

class SoundModeCubit extends Cubit<SoundModeStatus> {
  late Timer _timer;
  SoundModeCubit() : super(SoundModeStatus.unknown) {
    getSoundMode();
  }

  void getSoundMode() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      var ringerStatus = await SoundMode.ringerModeStatus;
      switch (ringerStatus) {
        case RingerModeStatus.unknown:
          emit(SoundModeStatus.unknown);
        case RingerModeStatus.normal:
          emit(SoundModeStatus.normal);
        case RingerModeStatus.silent:
          emit(SoundModeStatus.silent);
        case RingerModeStatus.vibrate:
          emit(SoundModeStatus.vibrate);
        default:
          emit(SoundModeStatus.unknown);
      }
    });
  }

  @override
  Future<void> close() {
    _timer.cancel();
    return super.close();
  }
}

enum SoundModeStatus { unknown, normal, silent, vibrate }
