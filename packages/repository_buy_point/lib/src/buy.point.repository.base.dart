import 'package:models/models.dart';
import 'package:service_buy_point/buy.point.service.dart';
import 'package:service_payment/service_payment.dart';

class BuyPointRepository {
  final BuyPointService _buyPointService;
  final ServicePayment _paymentService;
  int currentPage = 1;
  BuyPointRepository(
      {BuyPointService? buyPointService, ServicePayment? paymentService})
      : _buyPointService = buyPointService ?? BuyPointService(),
        _paymentService = paymentService ?? ServicePayment();

  Future<List<BuyPointOptionModel>> getListPointOption(String token) async {
    currentPage = 1;
    return await _buyPointService.getListPointOption(token, currentPage);
  }

  Future<List<BuyPointOptionModel>> loadListPointOptionMore(
      String token) async {
    currentPage++;
    return await _buyPointService.getListPointOption(token, currentPage);
  }

  // Future<String?> buyPoint(String token, BuyPointOptionModel option) async {
  //   var dataPaymentMethod = await _paymentService.createPaymentMethod();
  //   print(dataPaymentMethod);
  //   if (dataPaymentMethod?.id.isNotEmpty ?? false) {
  //     var isSuccess = await _buyPointService.buyPoint(token, option.id, dataPaymentMethod!.id);
  //     if (isSuccess) {
  //       return dataPaymentMethod.id;
  //     }
  //   }
  //   return null;
  // }

  // Future<String?> buyPointPlatform(String token, BuyPointOptionModel option) async {
  //   var dataPaymentMethod = await _paymentService.createPaymentMethodPlatform(option);
  //   print(dataPaymentMethod);
  //   if (dataPaymentMethod?.id.isNotEmpty ?? false) {
  //     var isSuccess = await _buyPointService.buyPoint(token, option.id, dataPaymentMethod!.id);
  //     if (isSuccess) {
  //       return dataPaymentMethod.id;
  //     }
  //   }
  //   return null;
  // }

  Future<bool> buyPointWithPaymentMethod(
      String token, BuyPointOptionModel option, String paymentMethodId) async {
    var isSuccess =
        await _buyPointService.buyPoint(token, option.id, paymentMethodId);
    return isSuccess;
  }

  // Future<List<PaymentMethodModel>> getListPaymentMethodInHistory(String token) async {
  //   var paymentMethods = await _paymentService.getPaymentMethods(token);

  //   return paymentMethods;
  // }

  Future<bool> buyPointInAppPurcheseGoogle({
    required String token,
    required String packageNamem,
    required String productId,
    required String tokenVerify,
    required String packageProductId,
  }) async {
    var isSuccess = await _buyPointService.buyPointInAppPurcheseGoogle(
      token: token,
      packageNamem: packageNamem,
      productId: productId,
      tokenVerify: tokenVerify,
      packageProductId: packageProductId,
    );
    return isSuccess;
  }

  Future<bool> buyPointInAppPurcheseApple({
    required String token,
    required String receiveData,
  }) async {
    return await _buyPointService.buyPointInAppPurcheseApple(
        token: token, receiveData: receiveData);
  }

  Future<bool> paymentSuccessGoogle({
    required String token,
    required String packageNamem,
    required String productId,
    required String tokenVerify,
    required String packageProductId,
  }) async {
    var isSuccess = await _buyPointService.paymentSuccessGoogle(
      token: token,
      packageNamem: packageNamem,
      productId: productId,
      tokenVerify: tokenVerify,
      packageProductId: packageProductId,
    );
    return isSuccess;
  }

  Future<bool> paymentSuccessApple({
    required String token,
    required String receiveData,
    required String productId,
  }) async {
    return await _buyPointService.paymentSuccessApple(
        token: token, receiveData: receiveData, productId: productId);
  }
}
