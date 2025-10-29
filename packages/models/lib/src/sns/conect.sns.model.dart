// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'conect.sns.model.g.dart';

@JsonSerializable()
class ConectSnsModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'user_id')
  final int? userId;
  @JsonKey(name: 'avatar')
  final String? avatar;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'sns_login')
  final String? snsLogin;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'is_admin')
  final bool? isAdmin;
  ConectSnsModel({
    this.id,
    this.userId,
    this.avatar,
    this.name,
    this.snsLogin,
    this.createdAt,
    this.updatedAt,
    this.isAdmin,
  });

  ConectSnsModel copyWith({
    int? id,
    int? userId,
    String? avatar,
    String? name,
    String? snsLogin,
    String? createdAt,
    String? updatedAt,
    bool? isAdmin,
  }) {
    return ConectSnsModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      avatar: avatar ?? this.avatar,
      name: name ?? this.name,
      snsLogin: snsLogin ?? this.snsLogin,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }

  factory ConectSnsModel.fromJson(Map<String, dynamic> json) =>
      _$ConectSnsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConectSnsModelToJson(this);
}
