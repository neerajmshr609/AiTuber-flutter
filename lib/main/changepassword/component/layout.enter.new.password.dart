import 'package:flutter/material.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/changepassword/component/button.click.continue.dart';

class LayoutenterNewPassword extends StatelessWidget {
  final Function() onTap;
  final Widget formInput;
  const LayoutenterNewPassword(
      {super.key, required this.onTap, required this.formInput});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
        leading:const BuottonBackComponent(),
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
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const SizedBox(height: 50),
                SizedBox(
                    width: 144,
                    height: 140,
                    child: Image.asset(
                      MyImageAsset.avatarBack,
                      fit: BoxFit.contain,
                    )),
                Container(
                    margin: const EdgeInsets.only(
                        top: 25, right: 30, left: 30, bottom: 20),
                    child: Text(
                      MyString.contentPageChangePassword,
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff333333)),
                    )),
                formInput,
                const SizedBox(
                  height: 40,
                ),
                const SizedBox(height: 20),
              ],
            ),
            Container(
              margin: EdgeInsets.only(
                  bottom: MediaQuery.of(context).size.width * 0.3),
              child: ButtonClickForgotPassword(
                width: 150,
                title: MyString.btnChangePass,
                onTap: onTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
