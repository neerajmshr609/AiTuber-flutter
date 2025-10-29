// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:url_launcher/url_launcher.dart';

import 'url.contact.dart';

enum DrawerType {
  emailManager,
  changePass,
  settingsNoti,
  connectSns,
  termsOfService,
  policy,
  serviceSurvey,
  ;
}

extension DrawerTypeExtension on DrawerType {
  String get name {
    switch (this) {
      case DrawerType.emailManager:
        return 'メールアドレス管理';
      case DrawerType.settingsNoti:
        return '通知設定';
      case DrawerType.connectSns:
        return '連携アカウント';
      case DrawerType.changePass:
        return 'パスワード変更';
      case DrawerType.termsOfService:
        return '利用規約';
      case DrawerType.policy:
        return 'プライバシーポリシー';
      case DrawerType.serviceSurvey:
        return 'お問い合わせ';
      default:
        return '';
    }
  }

  Function get function {
    switch (this) {
      case DrawerType.emailManager:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerManagerMail);
        };
      case DrawerType.settingsNoti:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerSettings);
        };
      case DrawerType.connectSns:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerConnectSns);
        };
      case DrawerType.changePass:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerRequestChangePasswords);
        };
      case DrawerType.termsOfService:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerTermsOfService);
        };
      case DrawerType.policy:
        return (BuildContext context) async {
          context.push(MainRouterPath.routerPolicy);
        };
      case DrawerType.serviceSurvey:
        return (BuildContext context) async {
          String url = MyContact.urlContact;
          if (await canLaunch(url)) {
            await launch(url);
          } else {
            throw 'Could not launch $url';
          }
        };
      default:
        return () {};
    }
  }
}
