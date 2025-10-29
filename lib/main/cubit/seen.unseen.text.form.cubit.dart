import 'package:bloc/bloc.dart';

class SeenUnseeenCubit extends Cubit<bool> {
  SeenUnseeenCubit() : super(false) {}

  void changeSeen() {
    emit(!state);
  }
}
