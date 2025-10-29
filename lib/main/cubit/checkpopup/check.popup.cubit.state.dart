// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class CheckPopupCubitState extends Equatable {
  final bool isOpen;
  final bool handleOffPopup;
  const CheckPopupCubitState({
    required this.isOpen,
    required this.handleOffPopup,
  });

  CheckPopupCubitState copyWith({
    bool? isOpen,
    bool? handleOffPopup,
  }) {
    return CheckPopupCubitState(
      isOpen: isOpen ?? this.isOpen,
      handleOffPopup: handleOffPopup ?? this.handleOffPopup,
    );
  }

  @override
  List<Object> get props => [isOpen, handleOffPopup];
}
