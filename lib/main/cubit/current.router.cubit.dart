import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ivy_influencer/main.router.dart';

class CurrentRouteCubit extends Cubit<String> {
  late StreamSubscription<String> streamCurrentRouter;
  CurrentRouteCubit() : super('') {
    streamCurrentRouter =
        MyNavigatorObserver.currentRouter.listen((currentRoute) {
      emit(currentRoute);
    });
  }

  @override
  Future<void> close() {
    streamCurrentRouter.cancel();
    return super.close();
  }
}
