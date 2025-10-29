import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/main/cubit/user.change.cubit.dart';
import 'package:models/models.dart';

class Avar extends StatelessWidget {
  const Avar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserChangeCubit, UserModel?>(
      builder: (context, state) {
        if (state != null) {
          if (state.avatarPath?.isEmpty ?? true) {
            return Image.asset(
              MyImageAsset.avarPlaceHolder,
              fit: BoxFit.cover,
            );
          }
          return Image.network(
            state.avatarPath ?? '',
            fit: BoxFit.cover,
          );
        } else {
          return Image.asset(
            MyImageAsset.avarPlaceHolder,
            fit: BoxFit.cover,
          );
        }
      },
    );
  }
}
