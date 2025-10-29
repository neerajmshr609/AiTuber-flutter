// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/authentication/authentication.bloc.dart';
import 'package:ivy_influencer/main/conectsns/conect.sns.cubit.dart';
import 'package:ivy_influencer/main/cubit/current.idol.stream.cubit.dart';
import 'package:ivy_influencer/main/login/login.cubit.dart';
import 'package:models/models.dart';
import 'package:repository_home/home.repository.dart';
import 'package:uni_links/uni_links.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class UniLink {
  static late StreamSubscription subscription;

  static Future<void> initUniLinks(BuildContext context) async {
    // Platform messages may fail, so we use a try/catch PlatformException.
    subscription = uriLinkStream.listen((Uri? uri) async {
      print('uriLinkStream $uri');
      if (extractToken(uri?.host ?? "") != "") {
        var token = await MySharedPreferences.getToken();
        if (token == "") {
          context.read<LoginCubit>().loginSnsAfterOpenAppTwitter(
              ProfileSnsModel(
                  snsLogin: SnsLogin.twitter.text,
                  uid: extractToken(uri?.host ?? "")));
        } else {
          context.read<ConectSnsCubit>().handleConnectSnsAfterOpenApp(
              ProfileSnsModel(
                  snsLogin: SnsLogin.twitter.text,
                  name: extractValueByKey(uri?.host ?? ""),
                  uid: extractToken(uri?.host ?? "")));
        }

        return;
      }
      Future.delayed(
          const Duration(milliseconds: 500), () => handleUri(context, uri));
    }, onError: (err) {});

    try {
      final initialLink = await getInitialLink();
      print('initialLink $initialLink');
      var uri = Uri.parse(initialLink ?? '');
      Future.delayed(
          const Duration(milliseconds: 2000), () => handleUri(context, uri));
    } on PlatformException {
      print('eror');
    }
  }

  static void handleUri(BuildContext context, Uri? uri) async {
    if (uri == null || uri.toString().isEmpty) return;
    var autheticate = context.read<AuthenticationBloc>();
    try {
      if (autheticate.state.status == AuthenticationStatus.authenticated) {
        var link = uri.toString();
        var dataTemp = link.split('?');
        if (dataTemp.length > 1) {
          final key = encrypt.Key.fromBase16(ConstKeyModel.keySecureDeeplink);
          final iv = encrypt.IV.fromBase16(ConstKeyModel.ivSecureDeeplink);
          final encrypter = encrypt.Encrypter(encrypt.AES(key));
          final decrypted = encrypter.decrypt(
              encrypt.Encrypted.fromBase64(dataTemp[1].split('&')[0]),
              iv: iv);
          var decryptedSplit = decrypted.split("&");
          var roomIdList = decryptedSplit.first.split("=");
          var roomId = 0;
          if (roomIdList.first == "id") {
            roomId = int.tryParse(roomIdList.last) ?? 0;
          }
          if (roomId > 0) {
            var token = await MySharedPreferences.getToken();
            RoomModel roomModel = await HomeRepository()
                .getRoomModel(token: token, idRoom: roomId);
            if (link
                .toLowerCase()
                .contains(MainRouterPath.routerLiveStream.toLowerCase())) {
              if (MyNavigatorObserver.listRoute.isNotEmpty) {
                if (MyNavigatorObserver.listRoute.last !=
                    MainRouterPath.routerLiveStream) {
                  context.push(MainRouterPath.routerLiveStream, extra: roomModel);
                } else {
                  if (context.read<CurrentIdolStreamCubit>().state !=
                      roomModel.idolId) {
                    context.pop();
                    context.push(MainRouterPath.routerLiveStream, extra: roomModel);
                  }
                }
              }
            }
          }
        }
      }
    } catch (e) {
      print(e);
    }
  }
}

String extractToken(String inputString) {
  List<String> keyValuePairs = inputString.split('&');
  for (String pair in keyValuePairs) {
    List<String> parts = pair.split('=');

    if (parts.length == 2 && parts[0] == 'token') {
      String token = parts[1];
      List<String> listValueToken = token.split("-");
      if (listValueToken.first.isNotEmpty) return listValueToken.first;
    }
  }
  return "";
}

String extractValueByKey(String inputString) {
  List<String> keyValuePairs = inputString.split('&');
  for (String pair in keyValuePairs) {
    List<String> parts = pair.split('=');

    if (parts.length == 2 && parts[0] == "username") {
      return parts[1];
    }
  }
  return "";
}
