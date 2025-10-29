import 'package:models/models.dart';
import 'package:service_login_bonus/login.bonus.service.dart';

class LoginBonusRepository {
  final LoginBonusService _loginBonusService;
  BonusModel? _bonus;
  LoginBonusRepository({LoginBonusService? loginBonusService})
      : _loginBonusService = loginBonusService ?? LoginBonusService();

  BonusModel? get bonus => _bonus;

  Future<bool> getLoginBonus(String token) async {
    var bonusData = await _loginBonusService.getLoginBonus(token);
    if (bonusData != null &&
        bonusData.coins != null &&
        bonusData.dayOfNumber != null) {
      _bonus = bonusData;
      return true;
    }
    return false;
  }

  Future<List<BonusModel>> getListBonus(String token) async {
    return await _loginBonusService.getListBonus(token);
    
  }
}
