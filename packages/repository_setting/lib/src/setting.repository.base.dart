import 'package:models/models.dart';
import 'package:service_setting/setting.service.dart';
import 'package:service_user/service_user.dart';

class SettingRepository {
  final SettingService _settingService;
  final ServiceUser _serviceUser;

  SettingRepository({SettingService? settingService, ServiceUser? serviceUser})
      : _settingService = settingService ?? SettingService(),
        _serviceUser = serviceUser ?? ServiceUser();

  Future<List<TutorialModel>> getTutorialImage() async {
    return await _settingService.getTutorialImage();
  }

  Stream<double> get speedAnimateIdol =>  _settingService.getSpeedAnimate();
  Stream<double> get ratioSpeedAnimateIdol =>  _settingService.getRatioSpeedAnimate();
  

  Future<String?> getUniLink() async {
    return await _settingService.getUniLink();
  }

  Future<String?> getLinkPolicy() async {
    return await _settingService.getLinkPolicy();
  }

  Future<List<String>> getListImageGift() async {
    return await _settingService.getListImageGift();
  }

  Future<List<String>> getListImageDefault(Gender gender) async {
    return await _settingService.getListImageDefault(gender);
  }

  Future<NameRandomModel> getListNameDefault() async {
    return await _settingService.getListNameDefault();
  }

  Future<List<ConectSnsModel>> getListConectSnsModel(String token) async {
    return await _settingService.getListConectSnsModel(token);
  }

  Future<bool> conectSns(
      {required String token, required SnsLogin snsLogin}) async {
    var profileSns = await _serviceUser.getProfileSns(snsLogin);
    if (profileSns != null) {
      return await _settingService.conectSns(
        token: token,
        uid: profileSns.uid ?? "",
        avatar: profileSns.avatar ?? ".",
        name: profileSns.name ?? ".",
        snsLogin: profileSns.snsLogin ?? "",
      );
    } else {
      return false;
    }
  }

  Future<bool> disConectSns(
      {required String token, required int idConectSns}) async {
    return await _settingService.disConectSns(
        token: token, idConectSns: idConectSns);
  }

  Future<bool> conectSnsAfterOpenAppTwitter(
      {required String token, required ProfileSnsModel profileSnsModel}) async {
    return await _settingService.conectSns(
      token: token,
      uid: profileSnsModel.uid ?? "",
      avatar: "",
      name: profileSnsModel.name ?? "",
      snsLogin: profileSnsModel.snsLogin ?? "",
    );
  }

  Future<Map<String, dynamic>> getParams() async {
     return await _settingService.getParams(
     
    );
  }
}
