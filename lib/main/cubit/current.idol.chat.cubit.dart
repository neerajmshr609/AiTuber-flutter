import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CurrentIdolChatCubit extends Cubit<int> {
  final _saveIdolKey = 'saveIdolKey';
  CurrentIdolChatCubit() : super(-1) {
    getLastIdolChat();
  }

  void changeIdol(int idIdol) {
    emit(idIdol);
    saveLastIdolChat();
  }

  void getLastIdolChat() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var idolId = prefs.getInt(_saveIdolKey);
    emit(idolId ?? -1);
  }

  void saveLastIdolChat() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_saveIdolKey, state);
  }
}
