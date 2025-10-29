// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'request.connect.sns.g.dart';

@JsonSerializable()
class RequestConectSnsModel {
  @JsonKey(name: 'uid')
  final String? uid;
  @JsonKey(name: 'avatar')
  final String? avatar;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'sns_login')
  final String? snsLogin;

  RequestConectSnsModel({
    this.uid,
    this.avatar,
    this.name,
    this.snsLogin,
  });

  RequestConectSnsModel copyWith({
    String? uid,
    String? avatar,
    String? name,
    String? snsLogin,
  }) {
    return RequestConectSnsModel(
      uid: uid ?? this.uid,
      avatar: avatar ?? this.avatar,
      name: name ?? this.name,
      snsLogin: snsLogin ?? this.snsLogin,
    );
  }

  factory RequestConectSnsModel.fromJson(Map<String, dynamic> json) =>
      _$RequestConectSnsModelFromJson(json);

  Map<String, dynamic> toJson() => _$RequestConectSnsModelToJson(this);
}
