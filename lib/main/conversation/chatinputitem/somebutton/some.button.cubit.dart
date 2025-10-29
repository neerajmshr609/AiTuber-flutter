import 'package:flutter_bloc/flutter_bloc.dart';

class SomeButtonShowCubit extends Cubit<bool> {
  SomeButtonShowCubit() : super(true);

  showAll() {
    emit(true);
  }

  hideAll() {
    emit(false);
  }
}
