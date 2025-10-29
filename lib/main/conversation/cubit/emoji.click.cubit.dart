import 'package:flutter_bloc/flutter_bloc.dart';

class EmojiOpenCubit extends Cubit<bool> {
  EmojiOpenCubit() : super(false);

  openEmoji() {
    emit(true);
  }

  closeEmoji() {
    emit(false);
  }
}
