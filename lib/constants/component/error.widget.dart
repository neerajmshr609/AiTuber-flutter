import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:models/models.dart';

import '../textstyle/text.style.asset.dart';

class ErrorWidgetApp extends StatelessWidget {
  final ErrorModel errorModel;
  const ErrorWidgetApp({super.key, required this.errorModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          // Text(
          //   MyString.errorTitle,
          //   style: MyTextStyle.heading4,
          // ),
          // const SizedBox(height: 12.0),
          Text(
            (errorModel.title != null && errorModel.title != "")
                ? errorModel.title!
                : MyString.errorTitle,
            style: MyTextStyle.body1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (errorModel.handleOk != null)
                ButtonNotClickMulti(
                    onTap: () {},
                    child: Container(
                      height: 40,
                      width: 100,
                      margin: const EdgeInsets.only(right: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          gradient: MyGradient.gradientMain,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Text(MyString.ok,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16)),
                    )),
              ButtonNotClickMulti(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        gradient: MyGradient.gradientMain,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Text(MyString.close,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16)),
                  ))
            ],
          )
        ],
      ),
    );
  }
}
