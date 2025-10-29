import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:pinput/pinput.dart';

class LayoutEnterPinCode extends StatelessWidget {
  final Function(String) onCompleted;
  const LayoutEnterPinCode({super.key, required this.onCompleted});

  @override
  Widget build(BuildContext context) {
    double widthPinField = 45;
    double heightPinField = 45;
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
                image: AssetImage(MyImageAsset.backgroundRegister),
                fit: BoxFit.fill)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 30, left: 20),
              padding: const EdgeInsets.all(10),
              child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: const Icon(
                    Icons.arrow_back_ios,
                    size: 20,
                    color: Colors.white,
                  )),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  MyString.enterYourCode,
                  style: MyTextStyle.heading3.copyWith(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Center(
              child: Pinput(
                length: 6,
                defaultPinTheme: PinTheme(
                  width: widthPinField,
                  height: heightPinField,
                  textStyle: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w600),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: widthPinField,
                  height: heightPinField,
                  textStyle: const TextStyle(
                      fontSize: 20,
                      color: Color.fromRGBO(0, 0, 0, 1),
                      fontWeight: FontWeight.w600),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                        color: const Color.fromARGB(255, 169, 169, 169),
                        width: 1),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color:
                            const Color.fromARGB(255, 0, 0, 0).withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: widthPinField,
                  height: heightPinField,
                  textStyle: const TextStyle(
                      fontSize: 20,
                      color: Color.fromRGBO(255, 255, 255, 1),
                      fontWeight: FontWeight.w600),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 228, 121, 255),
                    border: Border.all(
                        color: const Color.fromARGB(255, 254, 86, 246)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                onCompleted: onCompleted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
