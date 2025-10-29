import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/main/livestream/gift/gift.component.dart';
import 'package:ivy_influencer/main/livestream/gift/gift.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.state.dart';
import 'package:models/models.dart';
import 'package:repository_authentication/authentication.repository.dart';

import '../../../constants/strings/string.asset.dart';
import '../../../constants/textstyle/text.style.asset.dart';

class GiftButton extends StatelessWidget {
  final RoomModel roomModel;
  const GiftButton({super.key, required this.roomModel});

  @override
  Widget build(BuildContext context) {
    return ButtonNotClickMulti(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (BuildContext context1) {
            return BlocProvider(
              create: (context) => GiftCubit(roomModel,
                  authenticationRepository:
                      context.read<AuthenticationRepository>()),
              child: GiftComponent(
                contextMain: context,
              ),
            );
          },
        );
      },
      child: BlocBuilder<LivestreamHideComponentCubit,
          LivestreamHideComponentCubitState>(
        builder: (context, stateHideComponent) {
          return (stateHideComponent.status == HideComponentStatus.hide)
              ? const SizedBox.shrink()
              : Container(
                  decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle),
                  padding: const EdgeInsets.all(9),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        MyImageAsset.iconGift,
                        width: 20,
                        height: 20,
                        color: Colors.white,
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      Text(MyString.liveStreamGift,
                          style: MyTextStyle.liveStreamTextButton.copyWith(
                              fontWeight: FontWeight.bold, color: Colors.white))
                    ],
                  ),
                );
        },
      ),
    );
  }
}
