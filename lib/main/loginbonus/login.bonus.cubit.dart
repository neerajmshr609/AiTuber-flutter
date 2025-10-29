// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/sharepreference/share.preference.dart';
import 'package:repository_login_bonus/login.bonus.repository.dart';

import 'login.bonus.cubit.state.dart';

class LoginBonusCubit extends Cubit<LoginBonusCubitState> {
  final LoginBonusRepository loginBonusRepository;

  LoginBonusCubit({LoginBonusRepository? loginBonusRepository})
      : loginBonusRepository = loginBonusRepository ?? LoginBonusRepository(),
        super(const LoginBonusCubitState(
            status: LoginBonusStatus.initial, listBonusModel: [])) {
    getListBonusModel();
  }

  void getListBonusModel() async {
    var token = await MySharedPreferences.getToken();
    var listBonusModel = await loginBonusRepository.getListBonus(token);
    emit(state.copyWith(listBonusModel: listBonusModel));
  }
}
