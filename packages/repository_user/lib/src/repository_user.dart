import 'dart:io';

import 'package:models/models.dart';
import 'package:rxdart/rxdart.dart';
import 'package:service_user/service_user.dart';

class UserRepository {
  final ServiceUser _serviceUser = ServiceUser();
  UserModel? _user;
  final _userChange = BehaviorSubject<UserModel?>();
  String? tokenFirebase;

  UserModel? getUser() {
    if (_user != null) return _user;
    return null;
  }

  signUp(Map<String, dynamic> map) {}

  Future<ResponseModel<UserModel>> logInWithEmailAndPassword(
      String email, String password) async {
    return _serviceUser.logInWithEmailAndPassword(email, password);
  }

  Stream<UserModel?> get user {
    return _userChange.stream;
  }

  void updateUser(UserModel? user) {
    _user = user;
    _userChange.add(user);
    if (user?.id != null && (user!.id! > 0)) {
      sendTokenFirebase(tokenFirebase ?? "");
    } else {
      removeTokenFirebase();
    }
  }

  Future<ResponseModel<UserModel>> logInWithToken(String token) async {
    return await _serviceUser.getUserModel(token);
  }

  Future<bool> sendTokenFirebase(String tokenFirebase) async {
    return await _serviceUser.sendTokenFirebase(tokenFirebase);
  }

  Future<bool> removeTokenFirebase() async {
    return await _serviceUser.removeTokenFirebase();
  }

  Future<String?> uploadImage({required File file}) async {
    return await _serviceUser.uploadImage(file: file);
  }

  Future<UserModel?> getUserModel(String token) async {
    var responseUser = await _serviceUser.getUserModel(token);
    return responseUser.response;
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
    return await _serviceUser.loginBySns(
      uid: uid,
      snsLogin: snsLogin,
      nickName: nickName,
      avatarPath: avatarPath,
      birthDay: birthDay,
      gender: gender,
      readConvention: readConvention,
    );
  }

  Future<bool> removeAccount(String token) async {
    try {
      return await _serviceUser.removeAccount(token);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> handleOnOffNotification(
      {required bool livstream,
      required bool message,
      required String token}) async {
    return await _serviceUser.handleOnOffNotification(
        livstream: livstream, token: token, message: message);
  }

  Future<TotalPointModel> getTotalPoint({required String token}) async {
    return await _serviceUser.getTotalPoint(token: token);
  }
}
