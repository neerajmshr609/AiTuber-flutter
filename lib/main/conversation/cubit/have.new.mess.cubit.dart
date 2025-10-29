import 'package:bloc/bloc.dart';

part 'have.new.mess.state.dart';

class HaveNewMessCubit extends Cubit<HaveNewMessState> {
  HaveNewMessCubit() : super(HaveNewMessState.none());

  void outSideMess() {
    emit(state.copyWith(isOutsideView: true));
  }

  void inSideMess() {
    emit(state.copyWith(isOutsideView: false));
  }

  void onHaveNewMess() {
    emit(state.copyWith(isAddNew: true));
  }

  void onAddMessDone() {
    emit(state.copyWith(isAddNew: false));
  }
}
