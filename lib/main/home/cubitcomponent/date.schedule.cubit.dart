import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository_home/home.repository.dart';

class DateScheduleCubit extends Cubit<String> {
  final HomeRepository homeRepository;
  final String dateSchedule;
  late StreamSubscription<String> _streamDateSchedule;

  DateScheduleCubit(
      {required this.dateSchedule, HomeRepository? homeRepository})
      : homeRepository = homeRepository ?? HomeRepository(),
        super(dateSchedule) {
    startStream();
  }

  startStream() async {
    _streamDateSchedule =
        homeRepository.streamTimeSchedule().listen((event) async {
      emit(event);
    });
  }

  @override
  Future<void> close() async {
    _streamDateSchedule.cancel();
    return super.close();
  }
}
