import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:models/models.dart';

class ControllerPlayAudioCubit extends Cubit<MessageModel> {
  ControllerPlayAudioCubit() : super(MessageModel());
  changePlayAudio(MessageModel messageModel) {
    emit(messageModel);
  }
}
