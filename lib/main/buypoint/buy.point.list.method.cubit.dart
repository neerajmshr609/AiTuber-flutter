import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_buy_point/buy.point.repository.dart';

class BuyPointListMethodCubit extends Cubit<List<PaymentMethodModel>> {
  final BuyPointRepository _buyPointRepository;
  BuyPointListMethodCubit({BuyPointRepository? buyPointRepository})
      : _buyPointRepository = buyPointRepository ?? BuyPointRepository(),
        super([PaymentMethodModel()]) {
    // getListPaymentMethod();
  }

  // void getListPaymentMethod() async {
  //   var token = await MySharedPreferences.getToken();
  //   var listPaymentMethod =
  //       await _buyPointRepository.getListPaymentMethodInHistory(token);
  //   emit([PaymentMethodModel(), ...listPaymentMethod
  //       .where((element) => element.typeCard == WalletType.card)]);
  // }
}
