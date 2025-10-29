// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class BuyPointCubitState extends Equatable {
  final BuyPointStatus status;
  final CheckPointStatus statusPoint;
  final String productId;
  const BuyPointCubitState({
    required this.status,
    required this.statusPoint,
    required this.productId,
  });

  BuyPointCubitState copyWith({
    BuyPointStatus? status,
    CheckPointStatus? statusPoint,
    String? productId,
  }) {
    return BuyPointCubitState(
      status: status ?? this.status,
      statusPoint: statusPoint ?? this.statusPoint,
      productId: productId ?? this.productId,
    );
  }

  @override
  List<Object> get props => [status, statusPoint, productId];
}

enum BuyPointStatus { initial, loading, successWithOutGift, successGift, error }

enum CheckPointStatus { initial, enough, notenough }
