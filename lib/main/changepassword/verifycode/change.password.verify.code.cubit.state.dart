import 'package:equatable/equatable.dart';

class ChangePasswordVerifyCodeState extends Equatable {
  final String email;
  final String code;
  const ChangePasswordVerifyCodeState({
    required this.email,
    required this.code,
  });
  static get empty => const ChangePasswordVerifyCodeState(email: '', code: '');

  ChangePasswordVerifyCodeState copyWith({
    String? email,
    String? code,
  }) {
    return ChangePasswordVerifyCodeState(
      email: email ?? this.email,
      code: code ?? this.code,
    );
  }

  @override
  List<Object> get props => [email, code];
}
