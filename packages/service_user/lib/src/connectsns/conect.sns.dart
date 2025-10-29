import 'dart:io';

import 'package:flutter_line_sdk/flutter_line_sdk.dart';
import 'package:flutter_login_facebook/flutter_login_facebook.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:models/models.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:twitter_login/twitter_login.dart';

import '../login/request.connect.sns.dart';

class ConectSns {
  static Future<RequestConectSnsModel?> getInforSnsGoogle() async {
    RequestConectSnsModel? requestConectSnsModel;
    GoogleSignIn googleSignIn = GoogleSignIn(
        clientId: Platform.isIOS ? ConstKeyModel.clientIdGoogle : null);
    try {
      final GoogleSignInAccount? userLogin = await googleSignIn.signIn();
      if (userLogin != null) {
        requestConectSnsModel = RequestConectSnsModel(
          uid: userLogin.id,
          name: userLogin.displayName ?? "",
          avatar: userLogin.photoUrl ?? "",
          snsLogin: SnsLogin.gmail.text,
        );
        return requestConectSnsModel;
      }
    } catch (e) {
      print("error: $e");
    }
    return requestConectSnsModel;
  }

  static Future<RequestConectSnsModel?> getInforSnsTwitter() async {
    RequestConectSnsModel? requestConectSnsModel;
    final twitterLogin = TwitterLogin(
      apiKey: ConstKeyModel.apiKeyTwitter,
      apiSecretKey: ConstKeyModel.apiSecretKeyTwitter,
      redirectURI: ConstKeyModel.redirectURITwitter,
    );
    try {
      final authResult = await twitterLogin.login();
      if (authResult.user != null) {
        requestConectSnsModel = RequestConectSnsModel(
          snsLogin: SnsLogin.twitter.text,
          uid: authResult.user?.id.toString(),
          name: authResult.user?.name ?? "",
          avatar: authResult.user?.thumbnailImage ?? "",
        );
        return requestConectSnsModel;
      }
    } catch (error) {
      print("error: $error");
    }
    return requestConectSnsModel;
  }

  static Future<RequestConectSnsModel?> getInforSnsFacebook() async {
    final fb = FacebookLogin();
    RequestConectSnsModel? requestConectSnsModel;
    try {
      final res = await fb.logIn(permissions: [
        FacebookPermission.publicProfile,
        FacebookPermission.email,
      ]);
      switch (res.status) {
        case FacebookLoginStatus.success:
          final profile = await fb.getUserProfile();
          // Get user profile image url
          final imageUrl = await fb.getProfileImageUrl(width: 100);
          requestConectSnsModel = RequestConectSnsModel(
            snsLogin: SnsLogin.facebook.text,
            uid: profile?.userId ?? "",
            name: profile?.name ?? "",
            avatar: imageUrl ?? "",
          );

          break;
        case FacebookLoginStatus.cancel:
          break;
        case FacebookLoginStatus.error:
          break;
      }
    } catch (error) {
      print("error: $error");
    }
    return requestConectSnsModel;
  }

  static Future<RequestConectSnsModel?> getInforSnsLine() async {
    RequestConectSnsModel? requestConectSnsModel;
    try {
      final result =
          await LineSDK.instance.login(scopes: ["profile", "openid", "email"]);
      if (result.userProfile != null) {
        requestConectSnsModel = RequestConectSnsModel(
          snsLogin: SnsLogin.line.text,
          uid: result.userProfile?.userId ?? "",
          name: result.userProfile?.displayName ?? "",
          avatar: result.userProfile?.pictureUrl ?? "",
        );
        return requestConectSnsModel;
      }
    } catch (error) {
      print("error: $error");
    }
    return requestConectSnsModel;
  }

  static Future<RequestConectSnsModel?> getInforApple() async {
    RequestConectSnsModel? requestConectSnsModel;
    try {
      final result = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      requestConectSnsModel = RequestConectSnsModel(
        snsLogin: SnsLogin.apple.text,
        uid: result.userIdentifier ?? "",
        name: result.givenName ??
            result.email ??
            result.familyName ??
            result.userIdentifier?.split('.')[1] ??
            "",
        avatar: result.userIdentifier?.split('.')[1] ?? "",
      );
      return requestConectSnsModel;
    } catch (error) {
      print("error: $error");
    }
    return requestConectSnsModel;
  }
}
