import 'package:equatable/equatable.dart';

class RegisterVerifyCodeState extends Equatable {
  final String email;
  final String code;
  const RegisterVerifyCodeState({
    required this.email,
    required this.code,
  });
  static get empty => const RegisterVerifyCodeState(email: '', code: '');

  RegisterVerifyCodeState copyWith({
    String? email,
    String? code,
  }) {
    return RegisterVerifyCodeState(
      email: email ?? this.email,
      code: code ?? this.code,
    );
  }

  @override
  List<Object> get props => [email, code];
}
