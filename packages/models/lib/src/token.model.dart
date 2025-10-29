// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';

part 'token.model.g.dart';

@JsonSerializable()
class TokenModel {
  final String token;
  final String refreshToken;
  final String expireTime;
  final String refreshTokenExpireTime;

  TokenModel({
    required this.token,
    required this.refreshToken,
    required this.expireTime,
    required this.refreshTokenExpireTime,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) =>
      _$TokenModelFromJson(json);

  Map<String, dynamic> toJson() => _$TokenModelToJson(this);

  TokenModel copyWith({
    String? token,
    String? refreshToken,
    String? expireTime,
    String? refreshTokenExpireTime,
  }) {
    return TokenModel(
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      expireTime: expireTime ?? this.expireTime,
      refreshTokenExpireTime:
          refreshTokenExpireTime ?? this.refreshTokenExpireTime,
    );
  }
}

@JsonSerializable()
class ResponseCheckLoginSns {
  TypeLoginSns? type;
  String? token;
  ProfileSnsModel? profileSnsModel;
  ResponseCheckLoginSns({
    this.type,
    this.token,
    this.profileSnsModel,
  });
  factory ResponseCheckLoginSns.fromJson(Map<String, dynamic> json) =>
      _$ResponseCheckLoginSnsFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCheckLoginSnsToJson(this);
  ResponseCheckLoginSns copyWith(
      {TypeLoginSns? type, String? token, ProfileSnsModel? profileSnsModel}) {
    return ResponseCheckLoginSns(
      type: type ?? this.type,
      token: token ?? this.token,
      profileSnsModel: profileSnsModel ?? this.profileSnsModel,
    );
  }
}
