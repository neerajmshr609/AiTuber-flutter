import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/my.dialog.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class LayOutDialog extends StatelessWidget {
  final String title;
  final String content;
  final Function() onTap;
  const LayOutDialog({
    super.key,
    required this.title,
    required this.content,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: MyDialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: MyTextStyle.body1
                    .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                color: Color(0xFFBBBBBB),
                height: 1,
                thickness: 1,
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                  child: Text(
                content,
                style: MyTextStyle.body1
                    .copyWith(fontSize: 12, fontWeight: FontWeight.w500),
              )),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: ButtonNotClickMulti(
                    onTap: onTap,
                    child: Container(
                      width: 150,
                      height: 40,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
