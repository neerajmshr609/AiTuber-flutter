import 'package:equatable/equatable.dart';

class ChangeMailVerifyCodeState extends Equatable {
  final String code;
  const ChangeMailVerifyCodeState({
    required this.code,
  });
  static get empty => const ChangeMailVerifyCodeState(code: '');

  ChangeMailVerifyCodeState copyWith({
    String? code,
  }) {
    return ChangeMailVerifyCodeState(
      code: code ?? this.code,
    );
  }

  @override
  List<Object> get props => [code];
}
