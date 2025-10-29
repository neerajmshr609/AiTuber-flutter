// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/main/livestream/component/favorite.button.dart';
import 'package:ivy_influencer/main/livestream/component/gift.button.dart';
import 'package:ivy_influencer/main/livestream/component/screen.shot.button.dart';
import 'package:ivy_influencer/main/livestream/component/upload.button.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.dart';
import 'package:ivy_influencer/main/livestream/hidecomponent/livestream.hide.component.cubit.state.dart';
import 'package:ivy_influencer/main/livestream/livestream.cubit.dart';

class AllButtonLiveStream extends StatelessWidget {
  const AllButtonLiveStream({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LivestreamHideComponentCubit,
        LivestreamHideComponentCubitState>(
      builder: (context, stateHideComponent) {
        return SizedBox(
          height: 60,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              (stateHideComponent.status == HideComponentStatus.hide)
                  ? SizedBox.shrink()
                  : ShareButton(),
              SizedBox(
                width: 5,
              ),
              (stateHideComponent.status == HideComponentStatus.hide)
                  ? SizedBox.shrink()
                  : ScreenShotButton(),
              SizedBox(
                width: 5,
              ),
              GiftButton(roomModel: context.read<LivestreamCubit>().room),
              SizedBox(
                width: 5,
              ),
              FavoriteButton(),
              SizedBox(
                width: 8,
              ),
            ],
          ),
        );
      },
    );
  }
}
