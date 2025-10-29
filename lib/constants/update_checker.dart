// ignore_for_file: sort_child_properties_last, prefer_function_declarations_over_variables, deprecated_member_use, depend_on_referenced_packages, use_build_context_synchronously, avoid_print

library new_version;

import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' show parse;
import 'package:http/http.dart' as http;
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class VersionStatus {
  final String localVersion;
  final String storeVersion;
  final String appStoreLink;
  final String? releaseNotes;

  VersionStatus._({
    required this.localVersion,
    required this.storeVersion,
    required this.appStoreLink,
    this.releaseNotes,
  });
}

class NewVersion {
  final String? iOSId;
  final String? androidId;
  final String? iOSAppStoreCountry;
  final String? forceAppVersion;

  NewVersion({
    this.androidId,
    this.iOSId,
    this.iOSAppStoreCountry,
    this.forceAppVersion,
  });

  Future<VersionStatus?> getVersionStatus() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    try {
      if (Platform.isIOS) {
        return _getiOSStoreVersion(packageInfo);
      } else if (Platform.isAndroid) {
        return _getAndroidStoreVersion(packageInfo);
      } else {
        debugPrint(
            'The target platform "${Platform.operatingSystem}" is not yet supported by this package.');
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<VersionStatus?> _getiOSStoreVersion(PackageInfo packageInfo) async {
    final id = iOSId ?? packageInfo.packageName;
    final parameters = {"bundleId": id};
    if (iOSAppStoreCountry != null) {
      parameters.addAll({"country": iOSAppStoreCountry!});
    }
    var uri = Uri.https("itunes.apple.com", "/lookup", parameters);
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      debugPrint('Failed to query iOS App Store');
      return null;
    }
    final jsonObj = json.decode(response.body);
    final List results = jsonObj['results'];
    if (results.isEmpty) {
      debugPrint('Can\'t find an app in the App Store with the id: $id');
      return null;
    }
    return VersionStatus._(
      localVersion: packageInfo.version,
      storeVersion: forceAppVersion ?? jsonObj['results'][0]['version'],
      appStoreLink: jsonObj['results'][0]['trackViewUrl'],
      releaseNotes: jsonObj['results'][0]['releaseNotes'],
    );
  }

  /// Android info is fetched by parsing the html of the app store page.
  Future<VersionStatus?> _getAndroidStoreVersion(
      PackageInfo packageInfo) async {
    final id = androidId ?? packageInfo.packageName;
    String storeVersion = '0.0.0';
    String? releaseNotes;
     final uri = Uri.https(
          "play.google.com", "/store/apps/details", {"id": id, "hl": "en"});
    try {
     
      final response = await http.get(uri);
      if (response.statusCode != 200) {
        debugPrint('Can\'t find an app in the Play Store with the id: $id');
        return null;
      }
      final document = parse(response.body);

      final additionalInfoElements = document.getElementsByClassName('hAyfc');
      if (additionalInfoElements.isNotEmpty) {
        final versionElement = additionalInfoElements.firstWhere(
          (elm) => elm.querySelector('.BgcNfc')!.text == 'Current Version',
        );
        storeVersion = versionElement.querySelector('.htlgb')!.text;

        final sectionElements = document.getElementsByClassName('W4P4ne');
        final releaseNotesElement = sectionElements.firstWhereOrNull(
          (elm) => elm.querySelector('.wSaTQd')!.text == 'What\'s New',
        );
        releaseNotes = releaseNotesElement
            ?.querySelector('.PHBdkd')
            ?.querySelector('.DWPxHb')
            ?.text;
      } else {
        final scriptElements = document.getElementsByTagName('script');
        final infoScriptElement = scriptElements.firstWhere(
          (elm) => elm.text.contains('key: \'ds:4\''),
        );

        final param = infoScriptElement.text
            .substring(20, infoScriptElement.text.length - 2)
            .replaceAll('key:', '"key":')
            .replaceAll('hash:', '"hash":')
            .replaceAll('data:', '"data":')
            .replaceAll('sideChannel:', '"sideChannel":')
            .replaceAll('\'', '"');
        final parsed = json.decode(param);
        final data = parsed['data'];

        storeVersion = data[1][2][140][0][0][0];
        releaseNotes = data[1][2][144][1][1];
      }
    } catch (e) {
      print(e);
    }

    return VersionStatus._(
      localVersion: packageInfo.version,
      storeVersion: forceAppVersion ?? storeVersion,
      appStoreLink: uri.toString(),
      releaseNotes: releaseNotes,
    );
  }

  void showUpdateDialog({
    required BuildContext context,
    required VersionStatus versionStatus,
    String dialogTitle = 'アップデートのお知らせ',
    String? dialogText,
    String updateButtonText = 'アップデート',
    bool allowDismissal = true,
    String dismissButtonText = '後で通知',
    VoidCallback? dismissAction,
  }) async {
    final dialogTitleWidget = Column(
      children: [
        Text(
          dialogTitle,
          style: MyTextStyle.title1.copyWith(
              color: Colors.black, fontSize: 15, fontWeight: FontWeight.w700),
        ),
        const SizedBox(
          height: 15,
        )
      ],
    );
    final dialogTextWidget = Text(
      dialogText ?? '新しいバージョンが利用可能です。\n最新版にアップデートしてご利用ください',
      style: MyTextStyle.body1.copyWith(
          color: Colors.black, fontSize: 13, fontWeight: FontWeight.w400),
    );

    final updateButtonTextWidget = Text(
      updateButtonText,
      style: MyTextStyle.body1.copyWith(
          color: const Color(0xFF458ee4),
          fontSize: 15,
          fontWeight: FontWeight.w500),
    );
    final updateAction = () {
      launchAppStore(versionStatus.appStoreLink);
      if (allowDismissal) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    };

    List<Widget> actions = [
      Platform.isAndroid
          ? TextButton(
              child: updateButtonTextWidget,
              onPressed: updateAction,
            )
          : CupertinoDialogAction(
              child: updateButtonTextWidget,
              onPressed: updateAction,
            ),
    ];

    if (allowDismissal) {
      final dismissButtonTextWidget = Text(
        dismissButtonText,
        style: MyTextStyle.body1.copyWith(
            color: const Color(0xFF458ee4),
            fontSize: 15,
            fontWeight: FontWeight.w500),
      );
      dismissAction = dismissAction ??
          () => Navigator.of(context, rootNavigator: true).pop();
      actions.insert(
        0,
        Platform.isAndroid
            ? TextButton(
                child: dismissButtonTextWidget,
                onPressed: dismissAction,
              )
            : CupertinoDialogAction(
                child: dismissButtonTextWidget,
                onPressed: dismissAction,
              ),
      );
    }

    await showDialog(
      context: context,
      barrierDismissible: allowDismissal,
      builder: (BuildContext context) {
        return WillPopScope(
            child: Platform.isAndroid
                ? AlertDialog(
                    title: dialogTitleWidget,
                    content: dialogTextWidget,
                    actions: actions,
                  )
                : CupertinoAlertDialog(
                    title: dialogTitleWidget,
                    content: dialogTextWidget,
                    actions: actions,
                  ),
            onWillPop: () => Future.value(allowDismissal));
      },
    );
  }

  Future<void> launchAppStore(String appStoreLink) async {
    debugPrint(appStoreLink);
    if (await canLaunch(appStoreLink)) {
      await launch(appStoreLink);
    } else {
      throw 'Could not launch appStoreLink';
    }
  }
}
