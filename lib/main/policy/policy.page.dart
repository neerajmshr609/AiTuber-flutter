import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:ivy_influencer/constants/bottonback.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';

class PolicyPage extends StatelessWidget {
  const PolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          MyString.titlePagePolicy,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
        ),
        actions: const [
          SizedBox(
            width: 44,
          )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.only(bottom: 20),
        child: InAppWebView(
          initialUrlRequest:
              URLRequest(url: WebUri("http://localhost:8080/policy.html")),
        ),
      ),
    );
  }
}
