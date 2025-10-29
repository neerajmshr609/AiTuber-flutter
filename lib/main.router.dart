import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/choose.image.on.click.dart';
import 'package:ivy_influencer/main/account/account.cubit.dart';
import 'package:ivy_influencer/main/account/account.page.dart';
import 'package:ivy_influencer/main/authentication/authentication.bloc.dart';
import 'package:ivy_influencer/main/buypoint/buy.point.cubit.dart';
import 'package:ivy_influencer/main/buypoint/buy.point.page.dart';
import 'package:ivy_influencer/main/changemail/change.mail.cubit.dart';
import 'package:ivy_influencer/main/changemail/change.mail.page.dart';
import 'package:ivy_influencer/main/changemail/manager.mail.page.dart';
import 'package:ivy_influencer/main/changemail/screen.change.mail.success.dart';
import 'package:ivy_influencer/main/changemail/verifycode/change.mail.verify.code.cubit.dart';
import 'package:ivy_influencer/main/changemail/verifycode/change.mail.verify.code.page.dart';
import 'package:ivy_influencer/main/changepassword/changepass/change.password.cubit.dart';
import 'package:ivy_influencer/main/changepassword/changepass/change.password.page.dart';
import 'package:ivy_influencer/main/changepassword/request.change.password.cubit.dart';
import 'package:ivy_influencer/main/changepassword/request.change.pasword.page.dart';
import 'package:ivy_influencer/main/changepassword/verifycode/change.password.verify.code.cubit.dart';
import 'package:ivy_influencer/main/changepassword/verifycode/change.password.verify.code.page.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.cubit.dart';
import 'package:ivy_influencer/main/chooseimage/choose.image.page.dart';
import 'package:ivy_influencer/main/conectsns/conect.sns.cubit.dart';
import 'package:ivy_influencer/main/conectsns/conect.sns.page.dart';
import 'package:ivy_influencer/main/cubit/current.idol.stream.cubit.dart';
import 'package:ivy_influencer/main/forgotpassword/changepass/forgot.password.change.pass.cubit.dart';
import 'package:ivy_influencer/main/forgotpassword/changepass/forgot.password.change.pass.page.dart';
import 'package:ivy_influencer/main/listnotification/detailnotification/detail.notification.page.dart';
import 'package:ivy_influencer/main/livestream/comment/comment.list.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.dart';
import 'package:ivy_influencer/main/livestream/livestream.page.dart';
import 'package:ivy_influencer/main/livestream/roomstatus/room.status.cubit.dart';
import 'package:ivy_influencer/main/livestream/soundmode/sound.mode.cubit.dart';
import 'package:ivy_influencer/main/login/login.cubit.dart';
import 'package:ivy_influencer/main/loginbonus/login.bonus.page.dart';
import 'package:ivy_influencer/main/main.page.dart';
import 'package:ivy_influencer/main/policy/policy.page.dart';
import 'package:ivy_influencer/main/setting/setting.cubit.dart';
import 'package:ivy_influencer/main/setting/setting.page.dart';
import 'package:ivy_influencer/main/splash/splash.page.dart';
import 'package:ivy_influencer/main/termsofservice/terms.of.service.page.dart';
import 'package:ivy_influencer/main/welcome/welcome.cubit.dart';
import 'package:ivy_influencer/main/welcome/welcome.page.dart';
import 'package:ivy_influencer/register/register.cubit.dart';
import 'package:ivy_influencer/register/register.page.dart';
import 'package:ivy_influencer/register/snsregister/sns.register.cubit.dart';
import 'package:ivy_influencer/register/snsregister/sns.register.page.dart';
import 'package:ivy_influencer/register/tutorial/tutorial.cubit.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';
import 'package:repository_livestream/livestream.repository.dart';
import 'package:repository_setting/setting.repository.dart';
import 'package:rxdart/rxdart.dart';

import 'main.router.constant.dart';
import 'main/buypoint/buypointoption/buy.point.option.cubit.dart';
import 'main/chooseimage/loadcategory/choose.image.bloc.dart';
import 'main/chooseimage/loadcategory/load.category.cubit.dart';
import 'main/forgotpassword/forgot.password.cubit.dart';
import 'main/forgotpassword/forgot.pasword.page.dart';
import 'main/forgotpassword/verifycode/forgot.password.verify.code.cubit.dart';
import 'main/forgotpassword/verifycode/forgot.password.verify.code.page.dart';
import 'main/livestream/comment/comment.cubit.dart';
import 'main/livestream/detecttime/detect.time.cubit.dart';
import 'main/livestream/follower/follower.cubit.dart';
import 'main/livestream/gift_receive/gift.receive.cubit.dart';
import 'main/livestream/idol/idol.cubit.dart';
import 'main/livestream/joiner/joiner.list.cubit.dart';
import 'main/livestream/joiner/joiner.total.cubit.dart';
import 'main/livestream/livestream.cubit.dart';
import 'main/livestream/reaction/reaction.cubit.dart';
import 'main/login/login.page.dart';
import 'main/splash/splash.bloc.dart';
import 'register/stepone/stepone.cubit.dart';
import 'register/steptwo/steptwo.cubit.dart';
import 'register/tutorial/tutorial.page.dart';
import 'register/verifycode/register.verify.code.cubit.dart';
import 'register/verifycode/register.verify.code.page.dart';

final router = GoRouter(
  observers: [MyNavigatorObserver()],
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider(
          create: (BuildContext context) => SplashBloc(),
          child: const SplashPage()),
    ),
    GoRoute(
      path: MainRouterPath.routerMain,
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      path: MainRouterPath.routerLoginBonus,
      builder: (context, state) => const LoginBonusPage(),
    ),
    GoRoute(
      path: MainRouterPath.routerWelcome,
      builder: (context, state) => BlocProvider(
          create: (BuildContext context) => WelcomeCubit(
                settingRepository: context.read<SettingRepository>(),
              ),
          child: const WelcomePage()),
    ),
    GoRoute(
      path: MainRouterPath.routerRegister,
      builder: (context, state) {
        CacheRegisterModel? cacheRegisterModel;
        if (state.extra != null && state.extra is CacheRegisterModel) {
          cacheRegisterModel = state.extra as CacheRegisterModel;
        }
        return MultiBlocProvider(providers: [
          BlocProvider(
            create: (BuildContext context) => RegisterCubit(
              authenticationRepository:
                  context.read<AuthenticationRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) =>
                SteponeCubit(dataCacheRegister: cacheRegisterModel),
          ),
          BlocProvider(
            create: (context) => SteptwoCubit(
                settingRepository: context.read<SettingRepository>(),
                dataCacheRegister: cacheRegisterModel),
          )
        ], child: const RegisterPage());
      },
    ),
    GoRoute(
        path: MainRouterPath.routerRegisterVerify,
        builder: (context, state) {
          String email = "";
          if (state.extra is String) {
            email = state.extra as String;
          }
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => RegisterVerifyCodeCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: RegisterVerifyCodePage(email: email));
        }),
    GoRoute(
      path: MainRouterPath.routerTutorial,
      builder: (context, state) => MultiBlocProvider(providers: [
        BlocProvider(
          create: (BuildContext context) => TutorialCubit(
              context.read<SettingRepository>(),
              context.read<AuthenticationRepository>()),
        ),
      ], child: const TutorialPage()),
    ),
    GoRoute(
      path: MainRouterPath.routerChooseImagePage,
      builder: (context, state) {
        ParamChooseImage data = ParamChooseImage();
        Gender gender = Gender.male;
        CacheRegisterModel? cacheRegisterModel;
        if (state.extra is ParamChooseImage) {
          ParamChooseImage data = state.extra as ParamChooseImage;
          gender = data.gender ?? Gender.male;
          cacheRegisterModel = data.cacheRegisterModel;
        }
        return MultiBlocProvider(providers: [
          BlocProvider(
            create: (context) => LoadCategoryCubit(),
          ),
          BlocProvider(
            create: (context) => ChooseImageBloc(data.currentImage),
          ),
          BlocProvider(
            create: (context) => ChooseImageCubit(
              settingRepository: context.read<SettingRepository>(),
              gender: gender,
              cacheRegisterModel: cacheRegisterModel,
            ),
          ),
        ], child: ChooseImagePage(cacheRegisterModel: cacheRegisterModel));
      },
    ),
    GoRoute(
        path: MainRouterPath.routerLiveStream,
        builder: (context, state) {
          final LivestreamRepository repository = LivestreamRepository();
          var roomModel = state.extra as RoomModel;
          var idolModel = roomModel.idol;
          context.read<CurrentIdolStreamCubit>().changeIdol(idolModel.id ?? -1);
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => LivestreamCubit(roomModel,
                  livestreamRepository: repository,
                  authenRepository: context.read<AuthenticationRepository>()),
            ),
            BlocProvider(
              create: (context) => LivestreamHideComponentCubit(),
            ),
            BlocProvider(
              create: (context) =>
                  CommentCubit(roomModel, livestreamRepository: repository),
            ),
            BlocProvider(
              create: (context) => CommentListCubit(
                  roomModel: roomModel,
                  livestreamRepository: repository,
                  authenRepository: context.read<AuthenticationRepository>()),
            ),
            BlocProvider(
              create: (context) =>
                  FollowerCubit(idolModel, livestreamRepository: repository),
            ),
            BlocProvider(
              create: (context) => JoinerListCubit(idolModel,
                  livestreamRepository: repository,
                  userId: context.read<AuthenticationBloc>().user!.id!),
            ),
            BlocProvider(
              create: (context) =>
                  JoinerTotalCubit(idolModel, livestreamRepository: repository),
            ),
            BlocProvider(
              lazy: true,
              create: (context) => IdolCubit(roomModel,
                  settingRepository: context.read<SettingRepository>()),
            ),
            BlocProvider(
              create: (context) =>
                  ReactionCubit(roomModel, livestreamRepository: repository),
            ),
            BlocProvider(
              create: (context) => GiftReceiveCubit(
                roomModel,
                livestreamRepository: repository,
              ),
            ),
            BlocProvider(
              create: (context) => DetectTimeCubit(
                roomModel,
                livestreamRepository: repository,
              ),
            ),
            BlocProvider(
              lazy: false,
              create: (context) => SoundModeCubit(),
            ),
            BlocProvider(
              create: (context) => RoomStatusCubit(
                  roomModel: roomModel, livestreamRepository: repository),
            ),
          ], child: LivestreamPage(roomModel));
        }),
    GoRoute(
        path: MainRouterPath.routerLogin,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => LoginCubit(
                  authenticationRepository:
                      context.read<AuthenticationRepository>()),
            ),
          ], child: const LoginPage());
        }),
    GoRoute(
        path: MainRouterPath.routerForgotPassword,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) =>
                  ForgotPasswordCubit(context.read<AuthenticationRepository>()),
            ),
          ], child: const ForgotPasswordPage());
        }),
    GoRoute(
        path: MainRouterPath.routerForgotPassVerify,
        builder: (context, state) {
          String email = "";
          if (state.extra is String) {
            email = state.extra as String;
          }
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => ForgotPasswordVerifyCodeCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: ForgotPasswordVerifyCodePage(email: email));
        }),
    GoRoute(
        path: MainRouterPath.routerForgotPasswordChangePass,
        builder: (context, state) {
          String email = "";
          if (state.extra is String) {
            email = state.extra as String;
          }
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => ForgotPasswordChangePassCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: ForgotPasswordChangePassPage(email: email));
        }),
    GoRoute(
        path: MainRouterPath.routerBuyPoint,
        builder: (context, state) {
          final giftSelected = (state.extra != null)
              ? state.extra as GiftLiveStreamModel
              : GiftLiveStreamModel();
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (context) => BuyPointCubit(
                context.read<AuthenticationRepository>(),
                giftLiveStreamModel: giftSelected,
              ),
            ),
            BlocProvider(
              create: (context) => BuyPointOptionCubit(),
            ),
          ], child: const BuyPointPage());
        }),
    GoRoute(
        path: MainRouterPath.routerAccount,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (context) => AccountCubit(
                  userModel:
                      context.read<AuthenticationRepository>().currentUser ??
                          const UserModel(),
                  authenticationRepository:
                      context.read<AuthenticationRepository>()),
            ),
          ], child: const AccountPage());
        }),

    //Change password
    GoRoute(
        path: MainRouterPath.routerRequestChangePasswords,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => RequestChangePasswordCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: const RequestChangePasswordPage());
        }),
    GoRoute(
        path: MainRouterPath.routerChangePassVerify,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => ChangePasswordVerifyCodeCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: const ChangePasswordVerifyCodePage());
        }),
    GoRoute(
        path: MainRouterPath.routerChangePasswords,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) =>
                  ChangePasswordCubit(context.read<AuthenticationRepository>()),
            ),
          ], child: const ChangePasswordPage());
        }),
    GoRoute(
        path: MainRouterPath.routerManagerMail,
        builder: (context, state) {
          return const ManagerMailPage();
        }),
    GoRoute(
        path: MainRouterPath.routerChangeMail,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) =>
                  ChangeMailCubit(context.read<AuthenticationRepository>()),
            ),
          ], child: const ChangeMailPage());
        }),
    GoRoute(
        path: MainRouterPath.routerChangeMailVerify,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => ChangeMailVerifyCodeCubit(
                  context.read<AuthenticationRepository>()),
            ),
          ], child: const ChangeMailVerifyCodePage());
        }),
    GoRoute(
        path: MainRouterPath.routerChangeMailSuccess,
        builder: (context, state) {
          return const ScreenChangeMailSuccess();
        }),
    GoRoute(
        path: MainRouterPath.routerTermsOfService,
        builder: (context, state) {
          return const TermsOfServicePage();
        }),
    GoRoute(
        path: MainRouterPath.routerConnectSns,
        builder: (context, state) {
          return BlocProvider(
            create: (context) =>
                ConectSnsCubit(context.read<SettingRepository>()),
            child: const ConectSnsPage(),
          );
        }),
    GoRoute(
        path: MainRouterPath.routerSnsRegister,
        builder: (context, state) {
          final profileSnsModel = (state.extra != null)
              ? state.extra as ProfileSnsModel
              : ProfileSnsModel();
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => RegisterCubit(
                  authenticationRepository:
                      context.read<AuthenticationRepository>()),
            ),
            BlocProvider(
              create: (BuildContext context) => SnsRegisterCubit(
                profileSnsModel: profileSnsModel,
                settingRepository: context.read<SettingRepository>(),
              ),
            ),
          ], child: const SnsRegisterPage());
        }),
    GoRoute(
        path: MainRouterPath.routerDetailNotification,
        builder: (context, state) {
          NoticationModel noticationModel = NoticationModel();
          if (state.extra is NoticationModel) {
            noticationModel = state.extra as NoticationModel;
          }
          return DetailNotificationPage(
            noticationModel: noticationModel,
          );
        }),
    GoRoute(
        path: MainRouterPath.routerPolicy,
        builder: (context, state) {
          return const PolicyPage();
        }),
    GoRoute(
        path: MainRouterPath.routerSettings,
        builder: (context, state) {
          return MultiBlocProvider(providers: [
            BlocProvider(
              create: (BuildContext context) => SettingCubit(
                  authenticationRepository:
                      context.read<AuthenticationRepository>()),
            ),
          ], child: const SettingPage());
        }),
  ],
);

class MyNavigatorObserver extends NavigatorObserver {
  static var listRoute = <String>[];
  static final BehaviorSubject<String> currentRouter =
      BehaviorSubject<String>();

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.add(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didPush route ${listRoute.join(',')}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.remove(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didPop route ${listRoute.join(',')}');
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.remove(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didRemove route ${listRoute.join(',')}');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    listRoute.remove(oldRoute?.settings.name ?? '');
    listRoute.add(newRoute?.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didReplace route ${listRoute.join(',')}');
  }
}

extension RouterMain on BuildContext {
  void popUntilPath(String routePath) {
    final router = GoRouter.of(this);
    while (router.location != routePath) {
      if (!router.canPop()) {
        return;
      }

      debugPrint('Popping ${router.location}');
      router.pop();
    }
  }
}
