// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:models/models.dart';

class ConectSnsCubitState extends Equatable {
  final ConectSnsStatus status;
  final SnsLogin? snsLogin;
  final List<ConectSnsModel> listConectSnsModel;

  const ConectSnsCubitState({
    this.status = ConectSnsStatus.initial,
    this.listConectSnsModel = const [],
    this.snsLogin,
  });

  ConectSnsCubitState copyWith({
    ConectSnsStatus? status,
    List<ConectSnsModel>? listConectSnsModel,
    SnsLogin? snsLogin,
  }) {
    return ConectSnsCubitState(
      status: status ?? this.status,
      listConectSnsModel: listConectSnsModel ?? this.listConectSnsModel,
      snsLogin: snsLogin ?? this.snsLogin,
    );
  }

  @override
  List<Object?> get props =>
      [status, listConectSnsModel, listConectSnsModel.length, snsLogin];
}

enum ConectSnsStatus { initial, loading, success, error }
