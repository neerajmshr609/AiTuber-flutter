import 'package:bloc/bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:models/models.dart';
import 'package:repository_notification/repository_notification.dart';

class NotifyUnseenCubit extends Cubit<UnSeenNoticationModel> {
  NotificationRepository repository;
  NotifyUnseenCubit(this.repository) : super(UnSeenNoticationModel()) {
    getUnSeeenNotification();
  }

  getUnSeeenNotification() async {
    var token = await MySharedPreferences.getToken();
    var countMess = await repository.getUnSeenNotification(token: token);
    emit(countMess);
  }

  resetNumberUnseen() {
    emit(UnSeenNoticationModel(all: 0, user: 0, campaign: 0));
  }
}
