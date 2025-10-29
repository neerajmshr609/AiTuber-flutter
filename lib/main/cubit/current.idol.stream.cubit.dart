import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CurrentIdolStreamCubit extends Cubit<int> {
  CurrentIdolStreamCubit() : super(-1) {
  }

  void changeIdol(int idIdol) {
    emit(idIdol);
  }
}
