// ignore_for_file: public_member_api_docs, sort_constructors_first, depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';
part 'profile.sns.model.g.dart';

@JsonSerializable()
class ProfileSnsModel {
  @JsonKey(name: 'uid')
  final String? uid;
  @JsonKey(name: 'avatar')
  final String? avatar;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'sns_login')
  final String? snsLogin;

  ProfileSnsModel({
    this.uid,
    this.avatar,
    this.name,
    this.snsLogin,
  });

  ProfileSnsModel copyWith({
    String? uid,
    String? avatar,
    String? name,
    String? snsLogin,
  }) {
    return ProfileSnsModel(
      uid: uid ?? this.uid,
      avatar: avatar ?? this.avatar,
      name: name ?? this.name,
      snsLogin: snsLogin ?? this.snsLogin,
    );
  }

  factory ProfileSnsModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileSnsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileSnsModelToJson(this);
}
