import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository_setting/setting.repository.dart';

import 'welcome.cubit.state.dart';

class WelcomeCubit extends Cubit<WelcomeCubitState> {
  final SettingRepository settingRepository;
  WelcomeCubit({required this.settingRepository})
      : super(const WelcomeCubitState(status: WelcomeCubitStatus.initial));
}
