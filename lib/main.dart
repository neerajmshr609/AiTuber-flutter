import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_line_sdk/flutter_line_sdk.dart';
import 'package:ivy_influencer/constants/component/connectivity/connectivity.wrapper.dart';
import 'package:ivy_influencer/constants/update_checker.dart';
import 'package:ivy_influencer/main/cubit/checkversion/check.version.cubit.dart';
import 'package:ivy_influencer/main/cubit/current.router.cubit.dart';
import 'package:ivy_influencer/main/cubit/notifyunseen/notify.unseen.cubit.dart';
import 'package:ivy_influencer/main/cubit/uni.link.cubit.dart';
import 'package:ivy_influencer/main/cubit/user.change.cubit.dart';
import 'package:ivy_influencer/main/listnotification/list.notification.cubit.dart';
import 'package:ivy_influencer/main/livestream/idol/idol.speed.cubit.dart';
import 'package:ivy_influencer/main/loginbonus/login.bonus.cubit.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_conversation/conversation.repository.dart';
import 'package:repository_login_bonus/login.bonus.repository.dart';
import 'package:repository_notification/repository_notification.dart';
import 'package:repository_setting/setting.repository.dart';

import 'constants/component/error/error.wrapper.dart';
import 'constants/component/loading/loading.wrapper.dart';
import 'constants/firemessage.dart';
import 'constants/mycamera/my.camera.type.cubit.dart';
import 'main.router.dart';
import 'main/authentication/authentication.bloc.dart';
import 'main/chooseimage/checkpermission/check.permission.cubit.dart';
import 'main/cubit/checkpopup/check.popup.cubit.dart';
import 'main/cubit/current.idol.chat.cubit.dart';
import 'main/cubit/current.idol.stream.cubit.dart';
import 'main/cubit/messunseen/mess.unseen.cubit.dart';
import 'main/login/login.cubit.dart';
import 'main/main.cubit.dart';

final GlobalKey<ScaffoldState> myKey = GlobalKey();
final InAppLocalhostServer localhostServer =
    InAppLocalhostServer(documentRoot: 'assets/web');
final NewVersion newVersion = NewVersion(iOSAppStoreCountry: "JP");
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LineSDK.instance
      .setup(ConstKeyModel.channelIDLine)
      .then((_) => print("LineSDK Prepared"));
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.aiimpluse.ivyInfluencer.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,
  );
  await Firebase.initializeApp();
  await FireMessage.registerToken();
  FireMessage.registerFirebase();

  if (!kIsWeb) {
    // start the localhost server
    await localhostServer.start();
  }
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(MyApp(FireMessage.authenticationRepository));
  });
}

class MyApp extends StatelessWidget {
  final AuthenticationRepository authenticationRepository;
  final LoginBonusRepository loginBonusRepository;
  final SettingRepository settingRepository;
  final NotificationRepository notificationRepository;
  MyApp(this.authenticationRepository, {super.key})
      : loginBonusRepository = LoginBonusRepository(),
        settingRepository = SettingRepository(),
        notificationRepository = NotificationRepository();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).platformBrightness == Brightness.dark;
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authenticationRepository),
        RepositoryProvider.value(value: loginBonusRepository),
        RepositoryProvider.value(value: settingRepository),
        RepositoryProvider.value(value: notificationRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (_) => AuthenticationBloc(
                    authenticationRepository: authenticationRepository,
                  )),
          BlocProvider(
              create: (_) => LoginCubit(
                    authenticationRepository: authenticationRepository,
                  )),
          BlocProvider(
              create: (_) => LoginBonusCubit(
                    loginBonusRepository: loginBonusRepository,
                  )),
          BlocProvider(
            create: (context) => CheckPermissionImageCubit(),
          ),
          BlocProvider(
            create: (context) =>
                IdolSpeedCubit(settingRepository: settingRepository),
          ),
          BlocProvider(
            create: (BuildContext context) => MainCubit(),
          ),
          BlocProvider(create: (_) => CurrentIdolChatCubit()),
          BlocProvider(create: (_) => CheckPopupCubit()),
          BlocProvider(create: (_) => CurrentIdolStreamCubit()),
          BlocProvider(create: (_) => CurrentRouteCubit()),
          BlocProvider(create: (_) => MyCameraTypeCubit()),
          BlocProvider(
              create: (_) => MessUnseenCubit(ConversationRepository())),
          BlocProvider(
              create: (_) => NotifyUnseenCubit(notificationRepository)),
          BlocProvider(
              lazy: false, create: (_) => UniLinkHostCubit(settingRepository)),
          BlocProvider(
              create: (_) => UserChangeCubit(authenticationRepository)),
          BlocProvider(
            create: (context) => ListNotificationCubit(
                notificationRepository: notificationRepository),
          ),
          BlocProvider(create: (_) => CheckVersionCubit()),
        ],
        child: ConnectivityWrapper(
          child: ErrorWrapper(
            child: LoadingWrapper(
              child: MaterialApp.router(
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                    primarySwatch: Colors.blue,
                    fontFamily: 'NotoSansJP',
                    navigationBarTheme: const NavigationBarThemeData(
                        backgroundColor: Colors.white)),
                routerConfig: router,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
