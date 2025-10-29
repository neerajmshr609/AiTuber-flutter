import 'package:bloc/bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:repository_conversation/conversation.repository.dart';

class MessUnseenCubit extends Cubit<int> {
  ConversationRepository conversationRepository;
  MessUnseenCubit(this.conversationRepository) : super(0) {
    getMessageUnSeeen();
  }

  getMessageUnSeeen() async {
    var token = await MySharedPreferences.getToken();
    var countMess =
        await conversationRepository.getAllConversationsUnSeen(token);
    emit(countMess);
  }

  resetNumberUnseen() {
    emit(0);
  }
}
