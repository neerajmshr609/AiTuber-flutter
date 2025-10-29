// // TODO: Put public facing types in this file.

// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'package:models/models.dart';
// import 'package:service_base/service_base.dart';
// import 'package:service_payment/stripe.dart';

// import '../model/service.payment.method.response.dart';

// /// Checks if you are awesome. Spoiler: you are.
import 'package:service_base/service_base.dart';

class ServicePayment extends BaseService {
  ServicePayment() {
    initService();
  }
  void initService() {
    // MyStripe.register();
  }

  // Future<void> pay() async {
  //   await MyStripe.pay();
  // }

  // Future<PaymentMethod?> createPaymentMethod() async {
  //   try {
  //     final paymentMethod = await Stripe.instance.createPaymentMethod(
  //       params: PaymentMethodParams.card(
  //         paymentMethodData: PaymentMethodData(),
  //       ),
  //     );
  //     return paymentMethod;
  //   } catch (e) {
  //     print(e);
  //   }
  //   return null;
  // }

  // Future<List<PaymentMethodModel>> getPaymentMethods(String token) async {
  //   var listData = await get<List<PaymentMethodModel>>(
  //     route: '/users/stripe/list_payment_method',
  //     headers: {
  //       "Authorization": "Bearer $token",
  //       "Content-Type": "application/json"
  //     },
  //     onConvert: (mapData) {
  //       print("Data: $mapData");
  //       return ServicePaymentMethodReponse.fromJson(mapData ?? {}).data ?? [];
  //     },
  //   );

  //   return listData ?? [];
  // }
}
