import 'package:json_annotation/json_annotation.dart';

enum Gender {
  @JsonValue("female")
  female('女性'),
  @JsonValue("male")
  male('男性'),
  ;

  final String text;

  const Gender(this.text);
}

extension GetName on Gender {
  String get name {
    switch (this) {
      case Gender.female:
        return "female";
      case Gender.male:
        return "male";
      default:
        return "";
    }
  }
}

enum SnsLogin {
  @JsonValue("Gmail")
  gmail("Gmail"),
  @JsonValue("Line")
  line("Line"),
  @JsonValue("Facebook")
  facebook("Facebook"),
  @JsonValue("Twitter")
  twitter("Twitter"),
  @JsonValue("Apple")
  apple("Apple"),
  ;

  final String text;
  const SnsLogin(this.text);
}

enum NotifyStatus {
  @JsonValue("有効")
  valid,
  @JsonValue("無効")
  invalid,
}

enum MessageType {
  @JsonValue("text")
  text,
  @JsonValue("audio")
  audio,
  @JsonValue("image")
  image
}

enum ResponseStatus {
  success('success'),
  error('error'),
  ;

  final String value;

  const ResponseStatus(this.value);
}

enum MessageSendBy {
  idol('idol'),
  user('user'),
  ;

  final String value;

  const MessageSendBy(this.value);
}

enum TypeLoginSns {
  login('login'),
  register('register'),
  ;

  final String value;

  const TypeLoginSns(this.value);
}

enum TypeComment {
  chat('chat'),
  noti('noti'),
  ;

  final String value;
  const TypeComment(this.value);
}

enum TypeNotifyStatus {
  @JsonValue("all")
  all("全体"),
  @JsonValue("user")
  user("あなた宛"),
  @JsonValue("campaign")
  campaign("キャンペーン"),
  ;

  final String value;
  const TypeNotifyStatus(this.value);
}

extension TypeNotifyStatusForCallApi on TypeNotifyStatus {
  String get valueCallApi {
    switch (this) {
      case TypeNotifyStatus.all:
        return "all";
      case TypeNotifyStatus.user:
        return "to_user";
      case TypeNotifyStatus.campaign:
        return "campaign";
      default:
        return "";
    }
  }
}

enum ReadStatus {
  @JsonValue("read")
  read,
  @JsonValue("unread")
  unread,
}

enum RoomStatus {
  open,
  close,
}

enum LivestreamScheduleStatus {
  livestreamed,
  livestreaming,
  notLivestreamedYet
}
