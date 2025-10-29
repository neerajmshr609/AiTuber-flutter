import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_buy_point/src/model/buy.point.option.response.model.dart';

import 'model/checkout.request.model.dart';
import 'model/checkout.response.model.dart';

class BuyPointService extends BaseService {
  Future<bool> buyPoint(String token, int? idOption, String? paymentMethodId) async {
    var listData = await postBodyString<bool>(
      headers: {
        "Authorization": token.isEmpty
            ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
            : token,
        "Content-Type": "application/json"
      },
      api: 'users/stripe/checkout',
      body: CheckoutRequestModel(idOption: idOption, paymentMethodId: paymentMethodId).toJson(),
    );
    return listData ?? false;
  }

  Future<List<BuyPointOptionModel>> getListPointOption(String token, int currentPage) async {
    var listData = await get<List<BuyPointOptionModel>>(
        headers: {
          "Authorization": token.isEmpty
              ? 'eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE2OTU5NzU1Njh9.vJQzOfauuhxs6DDsG0--0HVCiWe-X-J085R3bsR9AKg'
              : token,
          "Content-Type": "application/json"
        },
        route: 'point_options?page=$currentPage',
        onConvert: (json) {
          return BuyPointOptionResponseModel.fromJson(json ?? {}).data ?? [];
        });
    return listData ?? [];
  }

  Future<bool> buyPointInAppPurcheseGoogle({
    required String token,
    required String packageNamem,
    required String productId,
    required String packageProductId,
    required String tokenVerify,
  }) async {
    var bodyData = {
      "package_name": packageNamem,
      "product_id": productId,
      "token": tokenVerify,
      "package_product_id": packageProductId,
    };
    var response = await postBodyString<CheckoutResponseModel>(
        timeOut: 100,
        headers: {"Authorization": token, "Content-Type": "application/json"},
        api: 'users/payments/google/verify',
        body: bodyData,
        onConvert: (json) {
          return CheckoutResponseModel.fromJson(json ?? {});
        });
    if (response != null && response.status == "success") {
      return true;
    }
    return false;
  }

  Future<bool> buyPointInAppPurcheseApple({
    required String token,
    required String receiveData,
  }) async {
    var bodyData = {
      "receive_data": receiveData,
    };
    var response = await postBodyString<CheckoutResponseModel>(
        timeOut: 100,
        headers: {"Authorization": token, "Content-Type": "application/json"},
        api: 'users/payments/apple/verify',
        body: bodyData,
        onConvert: (json) {
          return CheckoutResponseModel.fromJson(json ?? {});
        });
    if (response != null && response.status == "success") {
      return true;
    }
    return false;
  }

  Future<bool> paymentSuccessGoogle({
    required String token,
    required String packageNamem,
    required String productId,
    required String packageProductId,
    required String tokenVerify,
  }) async {
    var bodyData = {
      "package_name": packageNamem,
      "product_id": productId,
      "token": tokenVerify,
      "package_product_id": packageProductId,
    };
    var response = await postBodyString<CheckoutResponseModel>(
        timeOut: 100,
        headers: {"Authorization": token, "Content-Type": "application/json"},
        api: 'users/payments/google/success',
        body: bodyData,
        onConvert: (json) {
          return CheckoutResponseModel.fromJson(json ?? {});
        });
    if (response != null && response.status == "success") {
      return true;
    }
    return false;
  }

  Future<bool> paymentSuccessApple({
    required String token,
    required String receiveData,
    required String productId,
  }) async {
    var bodyData = {
      "receive_data": receiveData,
      "product_id": productId,
    };
    var response = await postBodyString<CheckoutResponseModel>(
        timeOut: 100,
        headers: {"Authorization": token, "Content-Type": "application/json"},
        api: 'users/payments/apple/success',
        body: bodyData,
        onConvert: (json) {
          return CheckoutResponseModel.fromJson(json ?? {});
        });
    if (response != null && response.status == "success") {
      return true;
    }
    return false;
  }
}
