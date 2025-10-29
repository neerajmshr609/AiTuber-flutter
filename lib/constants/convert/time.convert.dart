// ignore_for_file: empty_catches
import 'package:intl/intl.dart';

import '../strings/string.asset.dart';

extension StringToTime on String {
  String get toMessageTime {
    try {
      DateTime formattedDate = DateFormat('yyyy/MM/dd HH:mm:ss')
          .parse(this)
          .add(const Duration(hours: 7));
      return DateFormat('HH:mm').format(formattedDate);
    } catch (e) {
      print('StringToTime toMyDateTime error');
      return '';
    }
  }

  bool isKatakana() {
    String input = this;
    final regex = RegExp(r'^[\u30A0-\u30FFー]+$');
    return regex.hasMatch(input);
  }
}

extension TimeFromMilisecond on int {
  String get time {
    var hours = this ~/ (3600 * 1000);
    var minutes = (this % (3600 * 1000)) ~/ (60 * 1000);
    var seconds = ((this % (3600 * 1000)) % (60 * 1000)) ~/ 1000;
    var value = '';
    if (hours > 0) {
      value = '$value $hours h';
    }
    if (minutes > 0) {
      value = '$value $minutes \'';
    }
    if (seconds > 0) {
      value = '$value $seconds giây';
    }
    return value;
  }

  String get displayTime {
    var duration = Duration(seconds: this);
    if (duration.inHours > 0) {
      return '${duration.inHours.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (duration.inMinutes % 60 > 0) {
      return '${(duration.inMinutes % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (duration.inSeconds % 3600 > 0) {
      return '00:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    return '00:00';
  }
}

extension StringToAge on String {
  int get toAge {
    try {
      DateTime formattedDate = DateFormat('yyyy/MM/dd').parse(this);
      return DateTime.now().year - formattedDate.year;
    } catch (e) {
      print('StringToAge toAge error');
      return 0;
    }
  }
}

extension DurationDisplay on Duration {
  String get display {
    if (inHours > 0) {
      return '${inHours.toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (inMinutes % 60 > 0) {
      return '${(inMinutes % 60).toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (inSeconds % 3600 > 0) {
      return '00:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    return '00:00';
  }
}

extension DisplayTimeExtension on String {
  String get disPlayTimeOnlineFromNow {
    var time = toMyTime;
    if (time == null) return '';
    var distanceTime = DateTime.now().difference(toMyTime!);
    if (distanceTime.inSeconds < 60) {
      return '${distanceTime.inSeconds}${MyString.timeSecond}';
    }
    if (distanceTime.inMinutes < 60) {
      return '${distanceTime.inMinutes}${MyString.timeMinute}';
    }
    return '${distanceTime.inHours}${MyString.timeHour}';
  }

  String get disPlayTimeFromNow {
    if (isEmpty) return MyString.timeNone;
    var time = toMyTime;
    if (time == null) return MyString.timeNone;
    var distanceTime = DateTime.now().difference(toMyTime!);
    if (distanceTime.inSeconds < 60) {
      return '${distanceTime.inSeconds}${MyString.timeSecond}';
    }
    if (distanceTime.inMinutes < 60) {
      return '${distanceTime.inMinutes}${MyString.timeMinute}';
    }
    return '${distanceTime.inHours}${MyString.timeHour}';
  }

  DateTime? get toMyDateTime {
    try {
      var format = DateFormat('yyyy/MM/dd');
      return format.parse(this).add(const Duration(hours: 7));
    } catch (e) {
      return null;
    }
  }

  DateTime? get toMyTime {
    try {
      var format = DateFormat('yyyy/MM/dd HH:mm:ss');
      return format.parse(this).add(const Duration(hours: 7));
    } catch (e) {
      return null;
    }
  }
}

String formatDateTimeConversation(String date) {
  try {
    DateTime dateTime = DateTime.parse(date).toLocal();
    DateTime currentDate = DateTime.now();
    if (dateTime.year == currentDate.year &&
        dateTime.month == currentDate.month &&
        dateTime.day == currentDate.day) {
      String formattedTime =
          "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
      return formattedTime;
    } else {
      String formattedDate =
          "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}";
      return formattedDate;
    }
  } catch (e) {}
  return "";
}
