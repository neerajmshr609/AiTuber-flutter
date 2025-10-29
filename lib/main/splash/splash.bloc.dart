import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:repository_setting/setting.repository.dart';

import 'splash.bloc.event.dart';
import 'splash.bloc.state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SettingRepository settingRepository = SettingRepository();
  SplashBloc() : super(SplashStateInitial()) {
    on<SaveImageGiftToCacheEvent>(_handleSaveImageGiftToCache);
  }
  Future<void> _handleSaveImageGiftToCache(
      SaveImageGiftToCacheEvent event, Emitter<SplashState> emit) async {
    var listImage = await settingRepository.getListImageGift();
    for (var element in listImage) {
      DefaultCacheManager().getSingleFile(element);
    }
  }
}
