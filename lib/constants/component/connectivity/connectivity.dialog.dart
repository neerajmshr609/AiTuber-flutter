import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/component/connectivity/connectivity.cubit.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class ConnectivityDialog extends StatefulWidget {
  const ConnectivityDialog({super.key});

  @override
  State<ConnectivityDialog> createState() => _ConnectivityDialogState();
}

class _ConnectivityDialogState extends State<ConnectivityDialog> {
  @override
  Widget build(BuildContext context) {
    return MyDialog(
      onClickOutSide: () {
        context.read<ConnectivityCubit>().closePopup();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
              width: 150,
              height: 100,
              child: Image.asset(MyImageAsset.iconNoInternet)),
          const SizedBox(height: 10),
          Text(
            MyString.noInternet,
            style: MyTextStyle.title1.copyWith(
                color: Colors.black, fontSize: 25, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Center(
            child: ButtonNotClickMulti(
                onTap: () {
                  context.read<ConnectivityCubit>().closePopup();
                },
                child: Container(
                  width: 120,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: MyGradient.gradientMain,
                      borderRadius: BorderRadius.circular(10)),
                  child: const Text(MyString.ok,
                      style: TextStyle(color: Colors.white)),
                )),
          ),
        ],
      ),
    );
  }
}
