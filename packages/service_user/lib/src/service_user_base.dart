// ignore_for_file: empty_catches, deprecated_member_use
// import 'dart:io';

import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:models/models.dart';
import 'package:service_base/service_base.dart';
import 'package:service_user/src/connectsns/conect.sns.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login/request.connect.sns.dart';
import 'login/response.check.login.sns.dart';
import 'login/response.login.model.dart';
import 'login/response.login.user.model.dart';
import 'login/response.total.point.model.dart';
import 'signup/request.signup.dart';
import 'signup/response.signup.dart';
import 'signup/response.upload.file.model.dart';

class ServiceUser extends BaseService {
  static saveToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(keyToken, token);
  }

  Future<ResponseModel<UserModel>> logInWithEmailAndPassword(
      String email, String password) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel<UserModel>();
    Map<String, String> requestBodyLogin = {
      "email": email,
      "password": password
    };
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "auth/login",
        body: requestBodyLogin,
        timeout: 50,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData != null &&
          responseData.token != null &&
          responseData.token != "") {
        responseUserModel = await getUserModel(responseData.token!);
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseUserModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        return responseUserModel;
      }
    } catch (e) {
      responseUserModel.errorModel = ErrorModel(
        title: "",
        content: "",
      );
    }
    return responseUserModel;
  }

  Future<ResponseModel<UserModel>> getUserModel(String token) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel();
    try {
      await saveToken(token);
      var responseUserData = await get<ResponseLoginUserModel>(
        route: "users/current_user",
        onConvert: (data) {
          print(data);
          return ResponseLoginUserModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseUserData != null && responseUserData.data != null) {
        responseUserModel.response = responseUserData.data;
        return responseUserModel;
      }
    } catch (e) {}
    return responseUserModel;
  }

//get Uer no save token;
  Future<ResponseModel<UserModel>> getUserModelNoSaveToken(String token) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel();
    try {
      var responseUserData = await get<ResponseLoginUserModel>(
        route: "users/current_user",
        onConvert: (data) {
          print(data);
          return ResponseLoginUserModel.fromJson(data ?? {});
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (responseUserData != null && responseUserData.data != null) {
        responseUserModel.response = responseUserData.data;
        return responseUserModel;
      }
    } catch (e) {}
    return responseUserModel;
  }

  Future<ResponseModel<UserModel>> loginBySns(
      {String? snsLogin,
      required String uid,
      required String nickName,
      required String avatarPath,
      required String birthDay,
      required String readConvention,
      required Gender gender}) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel();
    var body = {
      "user": {
        "uid": uid,
        "email": "",
        "nick_name": nickName,
        "avatar_path": avatarPath,
        "birth_day": birthDay,
        "gender": gender.name,
        "sns_login": snsLogin,
        "read_convention": readConvention,
      }
    };
    var responseData = await postBodyString<ResponseLoginModel>(
        api: "auth/sns_login",
        body: body,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
        headers: {"Content-Type": "application/json"});
    if (responseData != null &&
        responseData.token != null &&
        responseData.token != "") {
      responseUserModel = await getUserModel(responseData.token!);
    } else if (responseData?.status != null &&
        responseData?.status == "error") {
      responseUserModel.errorModel = ErrorModel(
        title: responseData?.message,
        content: responseData?.detail,
      );
      return responseUserModel;
    } else {
      responseUserModel.errorModel = ErrorModel(
        title: "",
        content: "",
      );
    }
    return responseUserModel;
  }

  //Register
  Future<ResponseSignupModel> register({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String nickName,
    required String readConvention,
    required String avatarPath,
    required String birthDay,
    required Gender gender,
  }) async {
    ResponseSignupModel responseSignupModel =
        ResponseSignupModel(status: '', message: '');
    RequestSignUpModel requestSignUpModel = RequestSignUpModel(
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      nickName: nickName,
      readConvention: readConvention,
      avatarPath: avatarPath,
      birthDay: birthDay,
      gender: gender,
    );
    try {
      var response = await postBodyString<ResponseSignupModel>(
        api: "users",
        body: requestSignUpModel.toJson(),
        timeOut: 200,
        onConvert: (data) {
          return ResponseSignupModel.fromJson(data ?? {});
        },
      );
      if (response != null) {
        return response;
      } else {
        responseSignupModel =
            ResponseSignupModel(status: 'error', message: 'error');

        return responseSignupModel;
      }
    } catch (e) {
      responseSignupModel =
          ResponseSignupModel(status: 'error', message: 'error');

      return responseSignupModel;
    }
  }

  //Send code register
  Future<ResponseModel<UserModel>> sendCode(String email, String code) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel<UserModel>();
    Map<String, String> requestBodyLogin = {"email": email, "code": code};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/confirm",
        body: requestBodyLogin,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData != null &&
          responseData.token != null &&
          responseData.token != "") {
        responseUserModel = await getUserModel(responseData.token!);
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseUserModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        return responseUserModel;
      }
    } catch (e) {
      responseUserModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
    }
    return responseUserModel;
  }

  //ForgotPassword
  Future<ResponseModel<bool>> senMailForgotPass({required String email}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"email": email};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "passwords/forgot",
        body: requestBody,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

// send code verify forgot password
  Future<ResponseModel<bool>> sendCodeForgotPassCode(
      {required String email, required String code}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"confirm_token": code};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "passwords/confirm",
        body: requestBody,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      print("OK: ${responseData?.status}");
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail ?? "",
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      print("Loi: $e");
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

  //Changepass after forgot password
  Future<ResponseModel<UserModel>> forgotPasswordChangePass(
      {required String email,
      required String pass,
      required String passConfirm}) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel<UserModel>();
    Map<String, String> requestBodyLogin = {
      "email": email,
      "password": pass,
      "password_confirmation": passConfirm
    };
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "passwords/reset",
        body: requestBodyLogin,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData != null &&
          responseData.token != null &&
          responseData.token != "") {
        responseUserModel = await getUserModelNoSaveToken(responseData.token!);
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseUserModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail ?? "",
        );
        return responseUserModel;
      }
    } catch (e) {
      responseUserModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
    }
    return responseUserModel;
  }

  Future<ResponseModel<UserModel>> updateProfile(
      {required String name,
      required String urlAvatar,
      required String readConvention,
      required String token}) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel<UserModel>();
    Map<String, String> requestBodyLogin = {
      "nick_name": name,
      "read_convention": readConvention,
      "avatar_path": urlAvatar,
    };
    try {
      var responseUserData = await patch<ResponseLoginUserModel>(
        api: "users",
        onConvert: (data) {
          return ResponseLoginUserModel.fromJson(data ?? {});
        },
        body: requestBodyLogin,
        headers: {'Authorization': 'Bearer $token'},
      );
      if (responseUserData != null && responseUserData.data != null) {
        responseUserModel.response = responseUserData.data;
        return responseUserModel;
      }
    } catch (e) {}
    return responseUserModel;
  }

  Future<bool> sendTokenFirebase(String tokenFirebase) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var tokenData = prefs.getString(keyToken);
      var responseData = await post<ResponseSignupModel>(
          api: "users/register_device_token",
          body: {"device_token": tokenFirebase},
          onConvert: (data) {
            print(data);
            return ResponseSignupModel.fromJson(data ?? {});
          },
          headers: {'Authorization': 'Bearer $tokenData'});
      if (responseData?.status == "success") {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeTokenFirebase() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var tokenData = prefs.getString(keyToken);
      if (tokenData != null) {
        var responseData = await delete(
            api: "users/revoke_device_token",
            headers: {'Authorization': 'Bearer $tokenData'});
        if (responseData?.status == "success") {
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<File> compressAndGetFile(File file) async {
    print(file.lengthSync());
    if (file.lengthSync() > 1024 * 1024) {
      double quality = ((1024 * 1024) / file.lengthSync()) * 100;
      final filePath = file.absolute.path;
      final lastIndex = filePath.lastIndexOf(RegExp(r'.jp'));
      final splitted = filePath.substring(0, (lastIndex));
      final outPath = "${splitted}_out${filePath.substring(lastIndex)}";
      var result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        outPath,
        quality: quality.toInt(),
      );
      if (result != null) {
        File fileConver = File(result.path);
        return fileConver;
      }
    }
    return file;
  }

  Future<String?> uploadImage({required File file}) async {
    try {
      var fileConvert = await compressAndGetFile(file);
      var responseUpFile = await upFile<ResponseUploadFileModel>(
        path: "/users/upload_file",
        file: fileConvert,
        timeOut: 100,
        onConvert: (data) {
          return ResponseUploadFileModel.fromJson(data ?? {});
        },
      );
      if (responseUpFile?.status == "success") {
        return responseUpFile?.data;
      }
    } catch (e) {
      print("Loiiiii: $e");
    }
    return null;
  }

  //Change Password
  Future<ResponseModel<bool>> senMailChangePass(
      {required String email, required String token}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"email": email};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/request_change_password",
        headers: {'Authorization': 'Bearer $token'},
        body: requestBody,
        onConvert: (data) {
          print(data);
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

  // send code verify forgot password
  Future<ResponseModel<bool>> sendCodeChangePassCode(
      {required String token, required String code}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"confirm_token": code};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/confirm_change_password",
        body: requestBody,
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      print("OK: ${responseData?.status}");
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail ?? "",
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      print("Loi: $e");
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

  //Changepass after forgot password
  Future<ResponseModel<bool>> changePassword(
      {required String token,
      required String pass,
      required String passConfirm}) async {
    ResponseModel<bool> responseUserModel =
        ResponseModel<bool>(response: false);
    Map<String, String> requestBodyLogin = {
      "password": pass,
      "password_confirmation": passConfirm
    };
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/reset_password",
        body: requestBodyLogin,
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData != null && responseData.status == "success") {
        responseUserModel.response = true;
        return responseUserModel;
      } else {
        responseUserModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail ?? "",
        );
        responseUserModel.response = false;
        return responseUserModel;
      }
    } catch (e) {
      responseUserModel.response = false;
    }
    return responseUserModel;
  }

  //Send mail for change mail
  Future<ResponseModel<bool>> senMailNewForChangeMail(
      {required String email, required String token}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"email": email};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/request_change_email",
        headers: {'Authorization': 'Bearer $token'},
        body: requestBody,
        onConvert: (data) {
          print(data);
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

  // send code verify Changemail
  Future<ResponseModel<bool>> sendCodeChangMailCode(
      {required String token, required String code}) async {
    ResponseModel<bool> responseModel = ResponseModel<bool>();
    Map<String, String> requestBody = {"confirm_token": code};
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "users/confirm_change_email",
        body: requestBody,
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      print("OK: ${responseData?.status}");
      if (responseData?.status != null && responseData?.status == "success") {
        responseModel.response = true;
        return responseModel;
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail ?? "",
        );
        responseModel.response = false;
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        responseModel.response = false;
        return responseModel;
      }
    } catch (e) {
      print("Loi: $e");
      responseModel.errorModel = ErrorModel(
        title: "Error",
        content: "Error",
      );
      responseModel.response = false;
    }
    return responseModel;
  }

  Future<RequestConectSnsModel?> getProfileSns(SnsLogin snsLogin) async {
    switch (snsLogin) {
      case SnsLogin.gmail:
        return await ConectSns.getInforSnsGoogle();
      case SnsLogin.facebook:
        return await ConectSns.getInforSnsFacebook();
      case SnsLogin.line:
        return await ConectSns.getInforSnsLine();
      case SnsLogin.twitter:
        return await ConectSns.getInforSnsTwitter();
      case SnsLogin.apple:
        return await ConectSns.getInforApple();
      default:
        return null;
    }
  }

  Future<ResponseModel<ResponseCheckLoginSns>> checkLoginSns(
      RequestConectSnsModel requestConectSnsModel) async {
    ResponseModel<ResponseCheckLoginSns> responseModel = ResponseModel();

    try {
      var responseCheckLoginSns = await post<ResponseCheckLoginSnsModel>(
        timeout: 20,
        api: "auth/sns_check",
        body: requestConectSnsModel.toJson(),
        onConvert: (data) {
          return ResponseCheckLoginSnsModel.fromJson(data ?? {});
        },
      );
      if (responseCheckLoginSns?.status != null &&
          responseCheckLoginSns?.status == "success") {
        responseCheckLoginSns?.data?.profileSnsModel = ProfileSnsModel(
            uid: requestConectSnsModel.uid,
            name: requestConectSnsModel.name,
            snsLogin: requestConectSnsModel.snsLogin);
        responseModel.response = responseCheckLoginSns?.data;
        return responseModel;
      } else if (responseCheckLoginSns?.status != null &&
          responseCheckLoginSns?.status == "error") {
        responseModel.errorModel = ErrorModel(
          title: responseCheckLoginSns?.message,
          content: "",
        );
        return responseModel;
      } else {
        responseModel.errorModel = ErrorModel(
          title: "Error",
          content: "Error",
        );
        return responseModel;
      }
    } catch (e) {
      print("Loi: $e");
    }
    return responseModel;
  }

  Future<ResponseModel<ResponseCheckLoginSns>> functionHandleLoginSns(
      SnsLogin snsLogin) async {
    ResponseModel<ResponseCheckLoginSns> responseModel = ResponseModel();
    var profileSns = await getProfileSns(snsLogin);
    if (profileSns != null) {
      return await checkLoginSns(profileSns);
    }
    return responseModel;
  }

  Future<ResponseModel<ResponseCheckLoginSns>> loginBySnsAfterOpenAppTwitter(
      ProfileSnsModel profileSnsMode) async {
    RequestConectSnsModel requestConectSnsModel = RequestConectSnsModel(
      uid: profileSnsMode.uid,
      name: "",
      avatar: "",
      snsLogin: profileSnsMode.snsLogin,
    );
    return await checkLoginSns(requestConectSnsModel);
  }

  Future<bool> removeAccount(String token) async {
    try {
      await delete(
        api: "users",
        headers: {'Authorization': 'Bearer $token'},
        onConvert: (data) {},
      );
      return true;
    } catch (e) {
      print("Error: $e");
      throw Exception('エラーが発生しました。後で再試行してください。');
    }
  }

  Future<UserModel?> handleOnOffNotification(
      {required bool livstream,
      required bool message,
      required String token}) async {
    try {
      Map<String, bool> requestBodyLogin = {
        "flg_idol_live_stream": livstream,
        "flg_idol_message": message,
      };
      var responseUserData = await postBodyString<ResponseLoginUserModel>(
        api: "settings/update_setting_notification",
        onConvert: (data) {
          return ResponseLoginUserModel.fromJson(data ?? {});
        },
        body: requestBodyLogin,
        headers: {'Authorization': 'Bearer $token'},
      );
      if (responseUserData?.status == "success") {
        return responseUserData?.data;
      }
    } catch (e) {
      print("Loi: $e");
    }
    return null;
  }

  Future<TotalPointModel> getTotalPoint({required String token}) async {
    try {
      var responseUserData = await get<ResponseTotalPointModel>(
        route: "users/get_points",
        onConvert: (data) {
          print(data);
          return ResponseTotalPointModel.fromJson(data ?? {});
        },
        headers: {'Authorization': 'Bearer $token'},
      );
      return responseUserData?.data ?? TotalPointModel();
    } catch (e) {
      print("Loi: $e");
      return TotalPointModel();
    }
  }
}
