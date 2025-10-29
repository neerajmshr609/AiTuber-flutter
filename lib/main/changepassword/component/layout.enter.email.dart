import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/changepassword/component/button.click.continue.dart';

class LayoutInputEmail extends StatelessWidget {
  final Widget formInput;
  final Function() onTap;
  const LayoutInputEmail(
      {super.key, required this.formInput, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: 40,
          shadowColor: Colors.transparent,
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[Color(0xff9190ed), Color(0xfff8c3d3)]),
            ),
          ),
          leading: const BuottonBackComponent(),
          centerTitle: true,
          title: const Text(
            MyString.forgotPass,
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
          ),
          actions: const [
            SizedBox(
              width: 44,
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  const SizedBox(height: 50),
                  SizedBox(
                      width: 144,
                      height: 140,
                      child: Image.asset(
                        MyImageAsset.avatarForgot,
                        fit: BoxFit.contain,
                      )),
                  Container(
                      margin: const EdgeInsets.only(
                          top: 25, right: 30, left: 30, bottom: 20),
                      child: Text(
                        MyString.contentPageForgotPassword,
                        style: MyTextStyle.body1.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff333333)),
                      )),
                  formInput,
                  const SizedBox(height: 20),
                ],
              ),
              Container(
                margin: EdgeInsets.only(
                    top: MediaQuery.of(context).size.width * 0.1),
                child: ButtonClickForgotPassword(
                  width: 100,
                  title: MyString.btnForgotPass,
                  onTap: onTap,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
