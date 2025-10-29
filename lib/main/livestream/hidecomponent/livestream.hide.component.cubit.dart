// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';

import 'livestream.hide.component.cubit.state.dart';

class LivestreamHideComponentCubit
    extends Cubit<LivestreamHideComponentCubitState> {
  LivestreamHideComponentCubit()
      : super(const LivestreamHideComponentCubitState(
            status: HideComponentStatus.show));

  handleActionTapScreen() {
    if (state.status == HideComponentStatus.show) {
      emit(state.copyWith(status: HideComponentStatus.hide));
    } else {
      emit(state.copyWith(status: HideComponentStatus.show));
    }
  }
}
