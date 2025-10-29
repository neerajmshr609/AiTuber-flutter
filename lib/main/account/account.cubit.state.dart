// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

class AccountCubitState extends Equatable {
  final AssetEntity? avatarFile;
  final String? avatarUrl;
  final AccountStatus accountStatus;
  final TypeFileAvatar typeFileAvatar;
  final String name;
  final String readConvention;
  final TotalPointModel totalPointModel;
  const AccountCubitState({
    this.avatarFile,
    this.avatarUrl,
    required this.accountStatus,
    required this.typeFileAvatar,
    this.name = "",
    this.readConvention = "",
    required this.totalPointModel,
  });

  AccountCubitState copyWith({
    AssetEntity? avatarFile,
    String? avatarUrl,
    AccountStatus? accountStatus,
    TypeFileAvatar? typeFileAvatar,
    String? name,
    String? readConvention,
    TotalPointModel? totalPointModel,
  }) {
    return AccountCubitState(
      avatarFile: avatarFile ?? this.avatarFile,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      accountStatus: accountStatus ?? this.accountStatus,
      typeFileAvatar: typeFileAvatar ?? this.typeFileAvatar,
      name: name ?? this.name,
      readConvention: readConvention ?? this.readConvention,
      totalPointModel: totalPointModel ?? this.totalPointModel,
    );
  }

  @override
  List<Object?> get props => [
        avatarFile,
        accountStatus,
        typeFileAvatar,
        avatarUrl,
        name,
        readConvention,
        totalPointModel
      ];
}

enum AccountStatus { initial, loading, success, error }

enum TypeFileAvatar { initial, url, file }
