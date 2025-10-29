// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class LoginCubitState extends Equatable {
  final LoginStatus status;
  final ResponseModel<ResponseCheckLoginSns> responseModel;
  const LoginCubitState({
    required this.status,
    required this.responseModel,
  });

  LoginCubitState copyWith({
    LoginStatus? status,
    ResponseModel<ResponseCheckLoginSns>? responseModel,
  }) {
    return LoginCubitState(
      status: status ?? this.status,
      responseModel: responseModel ?? this.responseModel,

    );
  }

  @override
  List<Object> get props => [status, responseModel];
}

enum LoginStatus { initial, loading, register, login, error }
