// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/my.life.cycle.dart';
import 'package:models/models.dart';
import 'package:repository_livestream/livestream.repository.dart';

import 'detect.time.cubit.state.dart';

class DetectTimeCubit extends Cubit<DetectTimeCubitState> {
  final LivestreamRepository _livestreamRepository;
  final RoomModel room;
  int _remainingTime =
      ConstKeyModel.timeAddPointLiveStrem; // 10 phút (10x60 giây)
  late Timer _timer;
  LifecycleEventHandler? observer;
  bool _isPaused = false;

  DetectTimeCubit(this.room, {LivestreamRepository? livestreamRepository})
      : _livestreamRepository = livestreamRepository ?? LivestreamRepository(),
        super(const DetectTimeCubitState(status: DetectTimeStatus.initial)) {
    ();
    startCubit();
  }

  startCubit() {
    _startTimer();
    observer = LifecycleEventHandler(
      resumeCallBack: () async {
        emit(state.copyWith(status: DetectTimeStatus.foreground));
        _resumeTimer();
      },
      suspendingCallBack: () async {
        emit(state.copyWith(status: DetectTimeStatus.background));
        _pauseTimer();
      },
      cancelCallBack: () async {
        emit(state.copyWith(status: DetectTimeStatus.background));
        _pauseTimer();
      },
    );
    WidgetsBinding.instance.addObserver(observer!);
  }

  @override
  Future<void> close() {
    _timer.cancel();
    if (observer != null) {
      WidgetsBinding.instance.removeObserver(observer!);
    }
    return super.close();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (!_isPaused) {
        if (_remainingTime > 0) {
          _remainingTime--;
        } else {
          _timer.cancel();
        }
        if (_remainingTime == 0) {
          int idolId = room.idol.id ?? 0;
          await addPointAfterTenMinute(idolId);
          _remainingTime = ConstKeyModel.timeAddPointLiveStrem;
        }
      }
    });
  }

  void _pauseTimer() {
    _isPaused = true;
  }

  void _resumeTimer() {
    _isPaused = false;
  }

  addPointAfterTenMinute(int idolId) async {
    var token = await MySharedPreferences.getToken();
    await _livestreamRepository.addPointAfterTenMinute(idolId, token);
  }
}
