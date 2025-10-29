import 'package:equatable/equatable.dart';

class ForgotPasswordVerifyCodeState extends Equatable {
  final String email;
  final String code;
  const ForgotPasswordVerifyCodeState({
    required this.email,
    required this.code,
  });
  static get empty => const ForgotPasswordVerifyCodeState(email: '', code: '');

  ForgotPasswordVerifyCodeState copyWith({
    String? email,
    String? code,
  }) {
    return ForgotPasswordVerifyCodeState(
      email: email ?? this.email,
      code: code ?? this.code,
    );
  }

  @override
  List<Object> get props => [email, code];
}
