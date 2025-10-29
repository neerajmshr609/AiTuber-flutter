import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';
import 'package:repository_buy_point/buy.point.repository.dart';

class BuyPointListChooseMethodCubit extends Cubit<PaymentMethodModel> {
  final BuyPointRepository _buyPointRepository;
  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();

  final TextEditingController cardNameController = TextEditingController();
  final TextEditingController cardNumberNameController =
      TextEditingController();
  final TextEditingController cardValidateController = TextEditingController();
  final TextEditingController cardCvcController = TextEditingController();
  BuyPointListChooseMethodCubit(
      {BuyPointRepository? buyPointRepository,
      PaymentMethodModel? paymentMethod})
      : _buyPointRepository = buyPointRepository ?? BuyPointRepository(),
        super(PaymentMethodModel());

  String? validateCardName(String? text) {
    if (cardNameController.text.isEmpty) {
      return MyString.notNul;
    }
    return null;
  }

  void onChangeCardNumber(String text) {
    if (text.isEmpty) return;
    var textNoSpace = text.replaceAll(' ', '');
    var totalNum = textNoSpace.length ~/ 4;
    var textReal = '';
    for (var i = 1; i < totalNum + 1; i++) {
      textReal = '$textReal${textNoSpace.substring(4 * (i - 1), 4 * i)}';
      if (4 * i != textNoSpace.length) {
        textReal = '$textReal ';
      }
    }
    textReal =
        '$textReal${textNoSpace.substring(4 * totalNum, textNoSpace.length)}';
    cardNumberNameController.text = textReal;
  }

  void onChangeDate(String text) {
    if (text.isEmpty) return;
    if (text.endsWith('/')) return;
    var textNoSpace = text.replaceAll('/', '');
    var totalNum = textNoSpace.length ~/ 2;
    var textReal = '';
    for (var i = 1; i < totalNum + 1; i++) {
      textReal = '$textReal${textNoSpace.substring(2 * (i - 1), 2 * i)}';
      if (2 * i != textNoSpace.length) {
        textReal = '$textReal/';
      }
    }
    textReal =
        '$textReal${textNoSpace.substring(2 * totalNum, textNoSpace.length)}';
    cardValidateController.text = textReal;
  }

  String? validateCardNumber(String? text) {
    if (cardNumberNameController.text.isEmpty) {
      return MyString.notNul;
    }
    return null;
  }

  String? validateCardDate(String? text) {
    if (cardValidateController.text.isEmpty) {
      return MyString.notNul;
    }
    return null;
  }

  String? validateCardCvc(String? text) {
    if (cardCvcController.text.isEmpty) {
      return MyString.notNul;
    }
    return null;
  }

  void updatePaymentMethod(PaymentMethodModel paymentMethod) async {
    if (paymentMethod.id != null) {
      cardNameController.text = '********';
      cardCvcController.text = '***';
      cardValidateController.text =
          '${paymentMethod.data?.expMonth}/${((paymentMethod.data?.expYear ?? 0) - DateTime.now().year).toString().padLeft(2, '0')}';
      cardNumberNameController.text =
          '**** **** **** ${paymentMethod.data?.last4}';
    } else {
      cardNameController.clear();
      cardCvcController.clear();
      cardValidateController.clear();
      cardNumberNameController.clear();
    }
    emit(paymentMethod);
  }
}
