// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class LoginBonusCubitState extends Equatable {
  final LoginBonusStatus status;
  final List<BonusModel> listBonusModel;
  const LoginBonusCubitState({
    required this.status,
    required this.listBonusModel,
  });

  LoginBonusCubitState copyWith({
    LoginBonusStatus? status,
    List<BonusModel>? listBonusModel,
  }) {
    return LoginBonusCubitState(
      status: status ?? this.status,
      listBonusModel: listBonusModel ?? this.listBonusModel,
    );
  }

  @override
  List<Object> get props => [status, listBonusModel, listBonusModel.length];
}

enum LoginBonusStatus { initial, loading, success, error }
