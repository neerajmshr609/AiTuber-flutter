import 'package:models/models.dart';

class RequestSignUpSns {
  String? email;
  String? userId;
  String nickName;
  String? avatarPath;
  SnsLogin? snsLogin;
  String? birthDay;
  String? gender;

  RequestSignUpSns({
    this.email,
    this.userId,
    required this.nickName,
    this.avatarPath,
    this.snsLogin,
    this.birthDay,
    this.gender,
  });
  Map<String, Map<String, String>> toMap() {
    return {
      "user": {
        "email": email ?? "",
        "uid": userId ?? "",
        "nick_name": nickName,
        "avatar_path": avatarPath ?? "",
        "sns_login": snsLogin?.text ?? "",
      }
    };
  }
}
