// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ConnectivityState extends Equatable {
  final Status status;
  const ConnectivityState({
    this.status = Status.haveInternet,
  });

  ConnectivityState copyWith({
    Status? status,
  }) {
    return ConnectivityState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [status];
}

enum Status {initial, haveInternet, noInternet}
