// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_bloc/flutter_bloc.dart';

import 'check.popup.cubit.state.dart';

class CheckPopupCubit extends Cubit<CheckPopupCubitState> {
  CheckPopupCubit()
      : super(const CheckPopupCubitState(isOpen: false, handleOffPopup: false));

  void openPopup() {
    emit(state.copyWith(isOpen: true, handleOffPopup: false));
  }

  void closePopup() async {
    emit(state.copyWith(isOpen: false,handleOffPopup: true));
  }

  void reset() {
    emit(state.copyWith(isOpen: false, handleOffPopup: false));
  }
}
