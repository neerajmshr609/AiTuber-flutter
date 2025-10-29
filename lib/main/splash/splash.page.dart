// ignore_for_file: use_build_context_synchronously, unused_local_variable

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/uni.link.dart';
import 'package:ivy_influencer/main.dart';
import 'package:ivy_influencer/main.router.dart';
import 'package:ivy_influencer/main/cubit/checkversion/check.version.cubit.dart';
import 'package:ivy_influencer/main/cubit/checkversion/check.version.cubit.state.dart';
import 'package:ivy_influencer/main/splash/splash.bloc.dart';
import 'package:ivy_influencer/main/splash/splash.bloc.event.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_login_bonus/login.bonus.repository.dart';
import 'package:repository_socket/socket.repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/assets/image.asset.dart';
import '../../constants/component/error/error.cubit.dart';
import '../../constants/component/error/error.cubit.state.dart';
import '../../constants/component/error/error.dialog.dart';
import '../../constants/sharepreference/share.preference.dart';
import '../../main.router.constant.dart';
import '../authentication/authentication.bloc.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with WidgetsBindingObserver {
  bool isActiveCall = false;
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      autoLogin(context.read<AuthenticationRepository>());
      checkInitialLink(context);
    });
    context.read<SplashBloc>().add(SaveImageGiftToCacheEvent());
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckVersionCubit, CheckVersionCubitState>(
      listener: (context, state) {
        if (!state.latestVersion && state.versionStatus != null) {
          newVersion.showUpdateDialog(
              context: context, versionStatus: state.versionStatus!);
        }
      },
      child: BlocListener<ErrorCubit, ErrorState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == ErrorStatus.showing) {
            showDialog(
              context: context,
              builder: (context) => ErrorDialog(
                child: state.widget,
              ),
            );
          }
        },
        child: BlocListener<AuthenticationBloc, AuthenticationState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) async {
          switch (state.status) {
            case AuthenticationStatus.authenticated:
              context.popUntilPath('/');
              var token = await MySharedPreferences.getToken();
              SocketRepository.startUse(token);
              var hasBonus = await context
                  .read<LoginBonusRepository>()
                  .getLoginBonus(token);
              if (hasBonus) {
                context.push(MainRouterPath.routerLoginBonus);
              } else {
                context.push(MainRouterPath.routerMain);
              }
              break;
            case AuthenticationStatus.unauthenticated:
              SocketRepository.stopUseApp();
              context.popUntilPath('/');
              context.push(MainRouterPath.routerWelcome);
              var dataCacheRegister =
                  await MySharedPreferences.getCacheRegister();
              if (dataCacheRegister != null) {
                context.push(MainRouterPath.routerRegister,
                    extra: dataCacheRegister);
              }
              break;
            default:
            }
          },
          child: Scaffold(
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(MyImageAsset.backgroundSplash),
                    fit: BoxFit.cover),
              ),
              child: Platform.isIOS
                  ? Center(
                      child: Image.asset(
                        MyImageAsset.logo,
                        width: MediaQuery.of(context).size.width * 0.8,
                      ),
                    )
                  : SplashAndroid(),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.detached:
        break;
      default:
    }
  }

  void autoLogin(AuthenticationRepository repo) async {
    String tokenData = await MySharedPreferences.getToken();
    if (tokenData != "") {
      try {
        await repo.logInWithToken(token: tokenData);
      } catch (e) {
        repo.requestEmptyUser();
      }
    } else {
      repo.requestEmptyUser();
    }
  }

  void checkInfo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = prefs.getString('receiverInfo');
    if (data != null) {
      isActiveCall = true;
      prefs.remove('receiverInfo');
    }
  }

  void checkInitialLink(BuildContext context) {
    UniLink.initUniLinks(context);
  }
}

class SplashAndroid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;

    TypeScreen screenType = TypeScreen.mdpi;

    // if (devicePixelRatio > 1.0 && devicePixelRatio <= 1.5) {
    //   screenType = TypeScreen.hpdi;
    // }
    // if (devicePixelRatio > 1.5 && devicePixelRatio <= 2) {
    //   screenType = TypeScreen.xhdpi;
    // }
    // if (devicePixelRatio > 2 && devicePixelRatio <= 3) {
    //   screenType = TypeScreen.xxhdpi;
    // }
    // if (devicePixelRatio > 3 && devicePixelRatio <= 4) {
    //   screenType = TypeScreen.xxxhdpi;
    // }
    // if (devicePixelRatio > 4) {
    //   screenType = TypeScreen.xxxhdpi;
    // }

    return Center(
      child: Image.asset(
        screenType.imageAsset,
      ),
    );
  }
}

enum TypeScreen {
  mdpi('android/app/src/main/res/mipmap-mdpi/logo.png'),
  hpdi('android/app/src/main/res/mipmap-hdpi/logo.png'),
  xhdpi('android/app/src/main/res/mipmap-xhdpi/logo.png'),
  xxhdpi('android/app/src/main/res/mipmap-xxhdpi/logo.png'),
  xxxhdpi('android/app/src/main/res/mipmap-xxxhdpi/logo.png');

  const TypeScreen(this.imageAsset);
  final String imageAsset;
}
