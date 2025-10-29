import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository_setting/setting.repository.dart';

import 'idol.cubit.speed.state.dart';

class IdolSpeedCubit extends Cubit<IdolCubitSpeedState> {
  final SettingRepository _settingRepository;
  late StreamSubscription<double> _listenSpeed;
  late StreamSubscription<double> _listenRatio;

  IdolSpeedCubit({SettingRepository? settingRepository})
      : _settingRepository = settingRepository ?? SettingRepository(),
        super(const IdolCubitSpeedState(ratio: 1, speed: 0.02)) {
    _listenSpeed = _settingRepository.speedAnimateIdol.listen((event) {
      emit(state.copyWith(speed: event));
    });

     _listenRatio = _settingRepository.ratioSpeedAnimateIdol.listen((event) {
      emit(state.copyWith(ratio: event));
    });
  }

  @override
  Future<void> close() {
    _listenSpeed.cancel();
    _listenRatio.cancel();
    return super.close();
  }
}
