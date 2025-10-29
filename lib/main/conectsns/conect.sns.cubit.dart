// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports, deprecated_member_use
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_setting/setting.repository.dart';
import 'package:url_launcher/url_launcher.dart';

import 'conect.sns.cubit.state.dart';

class ConectSnsCubit extends Cubit<ConectSnsCubitState> {
  final SettingRepository settingRepository;
  ConectSnsCubit(this.settingRepository) : super(const ConectSnsCubitState()) {
    getListConectSns();
  }

  getListConectSns() async {
    emit(state.copyWith(status: ConectSnsStatus.loading));
    var token = await MySharedPreferences.getToken();
    var listConectSns = await settingRepository.getListConectSnsModel(token);
    emit(state.copyWith(
        status: ConectSnsStatus.success, listConectSnsModel: listConectSns));
  }

  void handleConectSns(SnsLogin snsLogin) async {
    emit(state.copyWith(status: ConectSnsStatus.loading));
    if (snsLogin == SnsLogin.twitter) {
      try {
        var isSuccess = await launch(ConstKeyModel.urlOpenAppTwitter);
        if (!isSuccess) {
          conectSns(snsLogin);
        } else {
          emit(state.copyWith(status: ConectSnsStatus.initial));
        }
      } catch (e) {
        conectSns(snsLogin);
      }
    } else {
      conectSns(snsLogin);
    }
  }

  conectSns(SnsLogin snsLogin) async {
    var token = await MySharedPreferences.getToken();
    var checkConectSns =
        await settingRepository.conectSns(token: token, snsLogin: snsLogin);
    if (checkConectSns) {
      var listConectSns = await settingRepository.getListConectSnsModel(token);
      emit(state.copyWith(
          status: ConectSnsStatus.success, listConectSnsModel: listConectSns));
    } else {
      emit(state.copyWith(status: ConectSnsStatus.error));
    }
    return checkConectSns;
  }

  Future<bool> disConectSns(int idConectSns) async {
    var token = await MySharedPreferences.getToken();
    var responseDelete = await settingRepository.disConectSns(
        token: token, idConectSns: idConectSns);
    var listConectSns = await settingRepository.getListConectSnsModel(token);
    emit(state.copyWith(
        status: ConectSnsStatus.success, listConectSnsModel: listConectSns));
    return responseDelete;
  }

  void selectedSnsLogin(SnsLogin snsLogin) {
    emit(state.copyWith(snsLogin: snsLogin, status: ConectSnsStatus.initial));
  }

  handleConnectSnsAfterOpenApp(ProfileSnsModel profileSnsModel) async {
    var token = await MySharedPreferences.getToken();
    var checkConectSns = await settingRepository.conectSnsAfterOpenAppTwitter(
        token: token, profileSnsModel: profileSnsModel);
    if (checkConectSns) {
      var listConectSns = await settingRepository.getListConectSnsModel(token);
      emit(state.copyWith(
          status: ConectSnsStatus.success, listConectSnsModel: listConectSns));
    } else {
      emit(state.copyWith(status: ConectSnsStatus.error));
    }
  }
}
