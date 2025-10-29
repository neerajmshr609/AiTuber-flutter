// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/component/loading/loading.cubit.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/cubit/uni.link.cubit.dart';
import 'package:ivy_influencer/main/livestream/livestream.cubit.dart';
import 'package:models/models.dart';
import 'package:share_plus/share_plus.dart';

import '../../../constants/assets/image.asset.dart';
import '../../../constants/strings/string.asset.dart';
import '../../../constants/textstyle/text.style.asset.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class ShareButton extends StatelessWidget {
  const ShareButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () async {
        context.read<LoadingCubit>().makeLoading();

        final key = encrypt.Key.fromBase16(ConstKeyModel.keySecureDeeplink);
        final iv = encrypt.IV.fromBase16(ConstKeyModel.ivSecureDeeplink);
        final encrypter = encrypt.Encrypter(encrypt.AES(key));

        var uri = Uri(
            host: context.read<UniLinkHostCubit>().state,
            scheme: 'https',
            path: MainRouterPath.routerLiveStream,
            queryParameters:
                context.read<LivestreamCubit>().room.toJsonToShare());
        var string = uri.toString();
        var listString = string.split('?');
        var encrypted = encrypter.encrypt(listString[1], iv: iv);
        print('${listString[0]}?${encrypted.base64}');
        await Share.share('${listString[0]}?${encrypted.base64}');

        context.read<LoadingCubit>().makeNoneLoading();
      },
      child: Container(
        decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
        padding: const EdgeInsets.all(12),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              MyImageAsset.iconUpload,
              width: 20,
              height: 20,
              color: Colors.white,
            ),
            const SizedBox(
              height: 3,
            ),
            Text(MyString.liveStreamUpload,
                style: MyTextStyle.liveStreamTextButton
                    .copyWith(fontWeight: FontWeight.bold, color: Colors.white))
          ],
        ),
      ),
    );
  }
}
