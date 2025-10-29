import 'package:models/models.dart';
import 'package:service_base/service_base.dart';

import 'model/login.bonus.response.model.dart';
import 'model/response.list.bonus.model.dart';

class LoginBonusService extends BaseService {
  Future<BonusModel?> getLoginBonus(String token) async {
    var response = await postBodyString<LoginBonusModelResponse>(
      api: 'users/daily_bonus',
      headers: {
        "Authorization": token.isEmpty
            ? ''
            : token,
        "Content-Type": "application/json"
      },
      onConvert: (json) => LoginBonusModelResponse.fromJson(json ?? {}),
      body: {},
    );
    return response?.data;
  }

  Future<List<BonusModel>> getListBonus(String token) async {
    try {
      var responseData = await get<ResponseListBonusModel>(
        route: "users/daily_bonus",
        onConvert: (data) {
          print(data);
          return ResponseListBonusModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseData?.status == "success") {
        return responseData?.data ?? [];
      }
    } catch (e) {
      print("Loi: $e");
    }
    return [];
  }
}
