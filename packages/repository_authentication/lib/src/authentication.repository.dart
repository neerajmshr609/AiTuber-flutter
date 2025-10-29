import 'dart:io';

import 'package:models/models.dart';
import 'package:repository_user/repository_user.dart';
import 'package:rxdart/rxdart.dart';
import 'package:service_user/service_user.dart';

class AuthenticationRepository {
  final ServiceUser _serviceUser = ServiceUser();

  AuthenticationRepository({
    UserRepository? userRepository,
  }) : _userRepository = userRepository ?? UserRepository();

  final UserRepository _userRepository;
  final userForAuthenChange = BehaviorSubject<UserModel?>();
  bool isRegister = false;

  Stream<UserModel?> get userForAuthen {
    return userForAuthenChange.stream;
  }

  Stream<UserModel?> get user {
    return _userRepository.user;
  }

  UserModel? get currentUser {
    return _userRepository.getUser();
  }

  UserModel updateUser(UserModel userModel) {
    // userChange.add(userModel);
    _userRepository.updateUser(userModel);
    return userModel;
  }

  Future<ResponseModel<UserModel>> logInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    var user = await _userRepository.logInWithEmailAndPassword(email, password);
    if (user.response != null) {
      userForAuthenChange.add(user.response);
      _userRepository.updateUser(user.response);
      return user;
    } else {
      return user;
    }
  }

  Future<ResponseModel<ResponseCheckLoginSns>> loginBySnsAfterOpenAppTwitter(ProfileSnsModel profileSnsMode) async {
    var user = await _serviceUser.loginBySnsAfterOpenAppTwitter(profileSnsMode);
    if (user.response != null && user.response?.type == TypeLoginSns.login) {
      await logInWithToken(token: user.response?.token ?? "");
      return user;
    }
    return user;
  }

  Future<ResponseModel<ResponseCheckLoginSns>> loginBySns(SnsLogin snsLogin) async {
    var user = await _serviceUser.functionHandleLoginSns(snsLogin);
    if (user.response != null && user.response?.type == TypeLoginSns.login) {
      await logInWithToken(token: user.response?.token ?? "");
      return user;
    }
    return user;
  }

  Future<void> logOut() async {
    await _userRepository.removeTokenFirebase();
    requestEmptyUser();
  }

  Future<ResponseModel<UserModel>> logInWithToken({required String token}) async {
    var user = await _userRepository.logInWithToken(token);
    userForAuthenChange.add(user.response);
    _userRepository.updateUser(user.response);

    return user;
  }

  void requestEmptyUser() {
    userForAuthenChange.add(null);
    _userRepository.updateUser(null);
  }

  Future<ResponseModel<ResponseStatusModel>> register({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String nickName,
    required String readConvention,
    required String avatarPath,
    required String birthDay,
    required Gender gender,
  }) async {
    var responseData = await _serviceUser.register(
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      nickName: nickName,
      readConvention: readConvention,
      avatarPath: avatarPath,
      birthDay: birthDay,
      gender: gender,
    );
    ResponseModel<ResponseStatusModel> result =
        ResponseModel(response: ResponseStatusModel(status: getResponseStatus(responseData.status), message: responseData.message));
    return result;
  }

  Future<ResponseModel<UserModel>> sendCode({
    required String email,
    required String code,
  }) async {
    var user = await _serviceUser.sendCode(email, code);
    if (user.response != null) {
      _userRepository.updateUser(user.response);

      return user;
    } else {
      return user;
    }
  }

  void updateUserFromTutorial() {
    final user = _userRepository.getUser();
    userForAuthenChange.add(user);
  }

  //Forgot password

  Future<ResponseModel<bool>> senMailForgotPass({required String email}) async {
    return await _serviceUser.senMailForgotPass(email: email);
  }

  Future<ResponseModel<bool>> senMailChangePass({required String email, required String token}) async {
    return await _serviceUser.senMailChangePass(email: email, token: token);
  }

  Future<ResponseModel<bool>> senMailNewForChangeMail({required String email, required String token}) async {
    return await _serviceUser.senMailNewForChangeMail(email: email, token: token);
  }

  Future<ResponseModel<bool>> sendCodeForgotPassCode({
    required String email,
    required String code,
  }) async {
    return _serviceUser.sendCodeForgotPassCode(email: email, code: code);
  }

  Future<ResponseModel<bool>> sendCodeChangePassCode({
    required String token,
    required String code,
  }) async {
    return _serviceUser.sendCodeChangePassCode(token: token, code: code);
  }

  Future<ResponseModel<bool>> sendCodeChangeMailCode({
    required String token,
    required String code,
  }) async {
    return _serviceUser.sendCodeChangMailCode(token: token, code: code);
  }

  Future<ResponseModel<UserModel>> forgotPasswordChangePass(
      {required String email, required String pass, required String passConfirm}) async {
    return await _serviceUser.forgotPasswordChangePass(email: email, pass: pass, passConfirm: passConfirm);
  }

  Future<ResponseModel<bool>> changePassword({required String token, required String pass, required String passConfirm}) async {
    return await _serviceUser.changePassword(token: token, pass: pass, passConfirm: passConfirm);
  }

  Future<ResponseModel<UserModel>> updateProfile({
    required String name,
    required String readConvention,
    required String urlAvatar,
    required String token,
  }) async {
    var user = await _serviceUser.updateProfile(name: name, urlAvatar: urlAvatar, token: token, readConvention: readConvention);
    if (user.response != null) {
      _userRepository.updateUser(user.response);
      return user;
    } else {
      return user;
    }
  }

  String? gettTokenFirebase() {
    if (_userRepository.tokenFirebase != null) return _userRepository.tokenFirebase;
    return null;
  }

  void updateTokenFirebase(String? token) {
    _userRepository.tokenFirebase = token;
  }

  Future<String?> uploadImage({required File file}) async {
    return await _userRepository.uploadImage(file: file);
  }

  Future<UserModel?> getUserMoodel({required String token}) async {
    var user = await _userRepository.getUserModel(token);
    _userRepository.updateUser(user);
    return user;
  }

  Future<ResponseModel<UserModel>> registerSns({
    String? snsLogin,
    required String nickName,
    required String avatarPath,
    required String birthDay,
    required Gender gender,
    required String uid,
    required String readConvention,
  }) async {
    var user = await _userRepository.registerSns(
      uid: uid,
      snsLogin: snsLogin,
      nickName: nickName,
      avatarPath: avatarPath,
      birthDay: birthDay,
      gender: gender,
      readConvention: readConvention,
    );
    if (user.response != null) {
      updateUser(user.response!);
    }
    return user;
  }

  Future<bool> removeAccount(String token) async {
    try {
      return await _userRepository.removeAccount(token);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> handleOnOffNotification({required bool livstream, required bool message, required String token}) async {
    var response = await _userRepository.handleOnOffNotification(livstream: livstream, token: token, message: message);
    if (response != null) {
      updateUser(response);
      return true;
    } else {
      return false;
    }
  }

  Future<TotalPointModel> getTotalPoint({required String token}) async {
    return await _userRepository.getTotalPoint(token: token);
  }
}
