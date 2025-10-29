// ignore_for_file: unnecessary_brace_in_string_interps, avoid_print

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:ivy_influencer/main/buypoint/buypointoption/buy.point.choose.method.cubit.dart';
import 'package:models/models.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_buy_point/buy.point.repository.dart';

import '../../constants/sharepreference/share.preference.dart';
import 'buy.point.cubit.state.dart';

class BuyPointCubit extends Cubit<BuyPointCubitState> {
  final BuyPointRepository _buyPointRepository;
  final AuthenticationRepository authenticationRepository;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  get key => _key;

  final GiftLiveStreamModel giftLiveStreamModel;
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  final bool _kAutoConsume = Platform.isIOS || true;
  String _kConsumableId = "";
  bool verifyPurchase = false;

  BuyPointCubit(this.authenticationRepository,
      {BuyPointRepository? buyPointRepository,
      required this.giftLiveStreamModel})
      : _buyPointRepository = buyPointRepository ?? BuyPointRepository(),
        super(const BuyPointCubitState(
            status: BuyPointStatus.initial,
            statusPoint: CheckPointStatus.initial,
            productId: '')) {
    _subscription = inAppPurchase.purchaseStream.listen(
        (List<PurchaseDetails> purchaseDetailsList) {
      _listenToPurchaseUpdated(purchaseDetailsList);
    }, onDone: () {
      _subscription.cancel();
    }, onError: (Object error) {
      print("onError: ${error}");
    });
  }

  purchaseProduct(String productId) async {
    emit(state.copyWith(status: BuyPointStatus.loading, productId: productId));
    try {
      if (Platform.isAndroid) {
        _kConsumableId = "${preProducIdGoogle}.$productId";
      } else {
        _kConsumableId = "${preProducIdApple}.$productId";
      }
      print("productId: $_kConsumableId");
      bool available = await inAppPurchase.isAvailable();
      if (!available) {
        emit(state.copyWith(
            status: BuyPointStatus.error,
            statusPoint: CheckPointStatus.initial));
      }
      final ProductDetailsResponse productDetailsResponse =
          await inAppPurchase.queryProductDetails({_kConsumableId});
      if (productDetailsResponse.notFoundIDs.contains(_kConsumableId)) {
        emit(state.copyWith(
            status: BuyPointStatus.error,
            statusPoint: CheckPointStatus.initial));
      }
      final ProductDetails productDetails =
          productDetailsResponse.productDetails.first;
      final PurchaseParam purchaseParam =
          PurchaseParam(productDetails: productDetails);
      await inAppPurchase.buyConsumable(
          purchaseParam: purchaseParam, autoConsume: _kAutoConsume);
    } catch (e) {
      print("purchaseProduct error: $e");
      emit(state.copyWith(
          status: BuyPointStatus.error, statusPoint: CheckPointStatus.initial));
    }
  }

  Future<void> _listenToPurchaseUpdated(
      List<PurchaseDetails> purchaseDetailsList) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      print("purchaseDetails: ${purchaseDetails.status}");
      if (purchaseDetails.status == PurchaseStatus.pending) {
        return;
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          emit(state.copyWith(
              status: BuyPointStatus.error,
              statusPoint: CheckPointStatus.initial));
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          verifyPurchase = await _verifyPurchase(purchaseDetails);

          if (!verifyPurchase) {
            emit(state.copyWith(
                status: BuyPointStatus.error,
                statusPoint: CheckPointStatus.initial));
          }
        }
        if (Platform.isAndroid) {
          if (!_kAutoConsume && purchaseDetails.productID == _kConsumableId) {
            final InAppPurchaseAndroidPlatformAddition androidAddition =
                inAppPurchase.getPlatformAddition<
                    InAppPurchaseAndroidPlatformAddition>();
            await androidAddition.consumePurchase(purchaseDetails);
          }
        }
        if (purchaseDetails.pendingCompletePurchase) {
          handleCompletePurchase(purchaseDetails);
        }
      }
    }
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    try {
      final info = await PackageInfo.fromPlatform();
      var token = await MySharedPreferences.getToken();
      if (Platform.isAndroid) {
        var checkResponse =
            await _buyPointRepository.buyPointInAppPurcheseGoogle(
          token: token,
          packageNamem: info.packageName,
          productId: state.productId,
          tokenVerify: purchaseDetails.verificationData.serverVerificationData,
          packageProductId: purchaseDetails.productID,
        );
        return checkResponse;
      } else {
        return await _buyPointRepository.buyPointInAppPurcheseApple(
          token: token,
          receiveData: purchaseDetails.verificationData.serverVerificationData,
        );
      }
    } catch (e) {
      print("Loi: $e");
      return false;
    }
  }

  handleCompletePurchase(PurchaseDetails purchaseDetails) async {
    await inAppPurchase.completePurchase(purchaseDetails);
    if (state.status == BuyPointStatus.loading) {
      if (verifyPurchase) {
        verifyPurchase = false;
        var checkResponse = await addPoint(purchaseDetails);
        if (checkResponse) {
          await updatePoint();
          if (giftLiveStreamModel.id != null && giftLiveStreamModel.id != 0) {
            emit(state.copyWith(status: BuyPointStatus.successGift));
          } else {
            emit(state.copyWith(status: BuyPointStatus.successWithOutGift));
          }
        } else {
          emit(state.copyWith(
              status: BuyPointStatus.error,
              statusPoint: CheckPointStatus.initial));
        }
      } else {
        emit(state.copyWith(
            status: BuyPointStatus.initial,
            statusPoint: CheckPointStatus.initial));
      }
    }
  }

  Future<bool> addPoint(PurchaseDetails purchaseDetails) async {
    try {
      final info = await PackageInfo.fromPlatform();
      var token = await MySharedPreferences.getToken();
      if (Platform.isAndroid) {
        var checkResponse = await _buyPointRepository.paymentSuccessGoogle(
          token: token,
          packageNamem: info.packageName,
          productId: state.productId,
          tokenVerify: purchaseDetails.verificationData.serverVerificationData,
          packageProductId: purchaseDetails.productID,
        );
        return checkResponse;
      } else {
        return await _buyPointRepository.paymentSuccessApple(
          productId: state.productId,
          token: token,
          receiveData: purchaseDetails.verificationData.serverVerificationData,
        );
      }
    } catch (e) {
      print("Loi: $e");
      return false;
    }
  }

  Future<void> updatePoint() async {
    var token = await MySharedPreferences.getToken();
    var userUdate = await authenticationRepository.getUserMoodel(token: token);
    if (userUdate == null) return;
    int pointUseAfterBuy = userUdate.point ?? 0;
    int pointGift = giftLiveStreamModel.point ?? 0;
    if (giftLiveStreamModel.id != null) {
      if (pointUseAfterBuy < pointGift) {
        emit(state.copyWith(statusPoint: CheckPointStatus.notenough));
      } else {
        emit(state.copyWith(statusPoint: CheckPointStatus.enough));
      }
    }
  }

  void openEndDrawer() {
    _key.currentState!.openEndDrawer();
  }

  void closeEndDrawer() {
    _key.currentState!.closeEndDrawer();
  }

  // Future<void> buyPoint(BuyPointOptionModel option) async {
  //   emit(state.copyWith(status: BuyPointStatus.loading));
  //   var token = await MySharedPreferences.getToken();
  //   var paymentMethodId = await _buyPointRepository.buyPoint(token, option);
  //   await updatePoint();
  //   if (giftLiveStreamModel.id != null && giftLiveStreamModel.id != 0) {
  //     emit(state.copyWith(status: BuyPointStatus.successGift));
  //   } else {
  //     emit(state.copyWith(status: BuyPointStatus.successWithOutGift));
  //   }
  //   if (paymentMethodId != null) {
  //     MySharedPreferences.save(keyPaymentMethod, paymentMethodId);
  //   }
  // }

  // void buyPointPlatformPayment(BuyPointOptionModel option, GiftLiveStreamModel giftLiveStreamModel) async {
  //   emit(state.copyWith(status: BuyPointStatus.loading));
  //   var token = await MySharedPreferences.getToken();
  //   var paymentMethodId = await _buyPointRepository.buyPointPlatform(token, option);
  //   await updatePoint();
  //   if (giftLiveStreamModel.id != null && giftLiveStreamModel.id != 0) {
  //     emit(state.copyWith(status: BuyPointStatus.successGift));
  //   } else {
  //     emit(state.copyWith(status: BuyPointStatus.successWithOutGift));
  //   }
  //   if (paymentMethodId != null) {
  //     MySharedPreferences.save(keyPaymentMethod, paymentMethodId);
  //   }
  // }

  Future<bool> buyPointWithPaymentMethod(
      BuyPointOptionModel option, String? paymentMethodId) async {
    emit(state.copyWith(status: BuyPointStatus.loading));
    var token = await MySharedPreferences.getToken();
    var isSucess = await _buyPointRepository.buyPointWithPaymentMethod(
        token, option, paymentMethodId ?? '');
    await updatePoint();
    if (giftLiveStreamModel.id != null && giftLiveStreamModel.id != 0) {
      emit(state.copyWith(status: BuyPointStatus.successGift));
    } else {
      emit(state.copyWith(status: BuyPointStatus.successWithOutGift));
    }

    return isSucess;
  }

  Future<bool> checkPaymentMethod() async {
    var paymentMethodId = await MySharedPreferences.getValue(keyPaymentMethod);
    if (paymentMethodId != null) {
      return true;
    }
    return false;
  }

  // void checkBuyPoint(BuyPointOptionModel option, GiftLiveStreamModel giftLiveStreamModel, BuyPointListChooseMethodCubit chooseMethodCubit) {
  //   if (chooseMethodCubit.state.id == null) {
  //     if (chooseMethodCubit.keyForm.currentState?.validate() ?? false) {
  //       var date = chooseMethodCubit.cardValidateController.text;
  //       var listData = date.split('/');
  //       var month = int.tryParse(listData[0]);
  //       var year = DateTime.now().year + (int.tryParse(listData[1]) ?? 0);
  //       Stripe.instance.dangerouslyUpdateCardDetails(CardDetails(
  //           number: chooseMethodCubit.cardNumberNameController.text,
  //           expirationYear: year,
  //           expirationMonth: month,
  //           cvc: chooseMethodCubit.cardCvcController.text));
  //       buyPoint(option);
  //     }
  //   } else {
  //     buyPointWithPaymentMethod(option, chooseMethodCubit.state.id);
  //   }
  // }

  @override
  Future<void> close() async {
    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      iosPlatformAddition.setDelegate(null);
    }
    _subscription.cancel();
    super.close();
  }
}
