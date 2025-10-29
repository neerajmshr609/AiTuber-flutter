import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.state.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.tab.dart';
import 'package:models/models.dart';
import 'package:repository_setting/setting.repository.dart';

class ChooseImageCubit extends Cubit<ChooseImageCubitState> {
  SettingRepository settingRepository;
  Gender gender;
  final CacheRegisterModel? cacheRegisterModel;
  ChooseImageCubit(
      {required this.settingRepository,
      required this.gender,
      this.cacheRegisterModel})
      : super(const ChooseImageCubitState(
            tabChooseImage: TabChooseImage.dafault, listUrl: [])) {
    getDefaultImage();
    setCacheRegister();
  }

  void changeOption(TabChooseImage value) {
    emit(state.copyWith(tabChooseImage: value));
  }

  getDefaultImage() async {
    emit(state.copyWith(
        listUrl: await settingRepository.getListImageDefault(gender)));
  }

  setCacheRegister() async {
    if (cacheRegisterModel != null && cacheRegisterModel?.reOpen == true) {
      await Future.delayed(const Duration(milliseconds: 500));
      emit(state.copyWith(tabChooseImage: TabChooseImage.local));
    }
  }
}
