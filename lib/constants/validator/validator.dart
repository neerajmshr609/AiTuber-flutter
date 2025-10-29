import '../strings/string.asset.dart';

class Validator {
  static RegExp hexEmail = RegExp(r'^.*@([\w-]+\.)+[\w-]{2,4}$');
  static RegExp hexPass = RegExp(r'^(?=.*[A-Z]).{8,32}$');
  static RegExp hexNeedOneUpper = RegExp(r'^.*[A-Z].*$');

  static get emailValidate => (String? text) {
        if (text == null || text.isEmpty) {
          return MyString.notNul;
        }
        if (!hexEmail.hasMatch(text)) {
          return MyString.notRight;
        }
        return null;
      };

  static get passValidate => (String? text) {
        if (text == null || text.isEmpty) {
          return MyString.notNul;
        }
        if (text.length < 8 || text.length > 32) {
          return MyString.passNotLong;
        }
        return null;
      };
}
