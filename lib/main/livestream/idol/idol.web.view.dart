import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../livestream.cubit.dart';
import 'idol.cubit.dart';
import 'idol.cubit.speed.state.dart';
import 'idol.cubit.state.dart';
import 'idol.speed.cubit.dart';

class IdolWebView extends StatefulWidget {
  const IdolWebView({super.key});

  @override
  _IdolWebViewState createState() => _IdolWebViewState();
}

class _IdolWebViewState extends State<IdolWebView> {
  InAppWebViewController? _controller;
  String idcode = 'a';
  @override
  Widget build(BuildContext context1) {
    var idolCode = context1.read<LivestreamCubit>().room.idolCode;
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<IdolCubit, IdolCubitState>(
            listenWhen: (previous, current) =>
                previous.idolData.facial != current.idolData.facial ||
                previous.idolData.motion != current.idolData.motion ||
                previous.idolData.currentBackground !=
                    current.idolData.currentBackground,
            listener: (context, state) {
              if (_controller == null) return;
              _controller?.evaluateJavascript(source: """
                            window.dispatchEvent(new CustomEvent("dataDetail", {detail: ${jsonEncode(state.idolData.toJson())}}));
                        """);
            },
          ),
          BlocListener<IdolCubit, IdolCubitState>(
              listener: (context, state) async {
            if (state.status == IdolCubitStatus.startPlaying) {
              _controller?.evaluateJavascript(source: """
                            window.dispatchEvent(new CustomEvent("startPlaying", {detail: ${jsonEncode({
                    'mora': state.moras,
                    'currentTime': state.currentTimeVoice
                  })}}));
                        """);
            }
            if (state.status == IdolCubitStatus.endPlaying) {
              _controller?.evaluateJavascript(source: """
                            window.dispatchEvent(new CustomEvent("endPlaying", {}));
                        """);
            }
          }),
          BlocListener<IdolCubit, IdolCubitState>(
              listenWhen: (previous, current) =>
                  previous.params != current.params,
              listener: (context, state) async {
                if (state.params != null) {
                  _controller?.evaluateJavascript(source: """
                            window.dispatchEvent(new CustomEvent("setParams", {detail: ${jsonEncode({
                        'param': state.params
                      })}}));
                        """);
                }
              }),
        ],
        child: BlocBuilder<IdolSpeedCubit, IdolCubitSpeedState>(
          builder: (context, state) {
            var link = "http://localhost:8080/index.html?idolCode=${idolCode}";
            if (state.speed > 0) {
              link = '$link&speedAnimate=${state.speed}';
            }
            if (state.ratio > 0) {
              link = '$link&ratioAnimate=${state.ratio}';
            }
            return InAppWebView(
              initialSettings: InAppWebViewSettings(),
              initialUrlRequest: URLRequest(url: WebUri(link)),
              onLoadStart: (controller, url) {
                print('start webview');

                print(url);
              },
              onWebViewCreated: (controller) {
                _controller = controller;
              },
              onReceivedError: (controller, request, error) {
                print('error webview');

                print(error);
              },
              onConsoleMessage: (controller, consoleMessage) {
                print(consoleMessage);
                
                if (consoleMessage.message == 'success') {
                  if (context1.read<IdolCubit>().state.params != null) {
                  _controller?.evaluateJavascript(source: """
                            window.dispatchEvent(new CustomEvent("setParams", {detail: ${jsonEncode({
                        'param': context.read<IdolCubit>().state.params
                      })}}));
                        """);
                  }
                  context.read<LivestreamCubit>().loadingDone();
                }
              },
              onLoadStop: (controller, url) {
                print('onLoadStop webview');

                print(url);
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {

    super.dispose();
  }
}
