// ignore_for_file: public_member_api_docs, sort_constructors_first, implementation_imports, depend_on_referenced_packages

import 'package:ivy_influencer/register/steptwo/steptwo.cubit.dart';
import 'package:models/models.dart';
import 'package:repository_setting/setting.repository.dart';

class SnsRegisterCubit extends SteptwoCubit {
  final ProfileSnsModel profileSnsModel;
  final SettingRepository settingRepository;
  SnsRegisterCubit(
      {required this.profileSnsModel, required this.settingRepository})
      : super(settingRepository: settingRepository) {
    nameController.text = profileSnsModel.name ?? "";
  }
}
