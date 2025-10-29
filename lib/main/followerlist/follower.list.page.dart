import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/avar.with.type.contact.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/component/appbar.page.dart';
import 'package:ivy_influencer/constants/gradient/gradient.text.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main.router.constant.dart';
import 'package:ivy_influencer/main/home/follower/home.list.follower.cubit.dart';
import 'package:models/models.dart';

class FollowListPage extends StatelessWidget {
  const FollowListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(MyImageAsset.backgroundRegister))),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const AppBarPage(
          title: MyString.followListTitle,
        ),
        body: BlocBuilder<HomeListFollowerCubit, ListLoadState<RoomModel>>(
          builder: (context, state) {
            var idols = state.list;
            return Container(
              color: Colors.white,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.all(20),
              child: idols.isNotEmpty
                  ? ListView.separated(
                      controller: context
                          .read<HomeListFollowerCubit>()
                          .scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemCount: idols.length,
                      itemBuilder: (context, index) {
                        var idol = idols[index];
                        return ChildIdolComponet(roomModel: idol);
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          width: 10,
                        );
                      },
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.15),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.6,
                            child: Image.asset(MyImageAsset.noFollowerIdol),
                          ),
                          const SizedBox(height: 10),
                          GradientText(MyString.titleNoFolows,
                              gradient: const LinearGradient(colors: [
                                Color(0xFFA139EF),
                                Color(0xFFDB73B9),
                              ], stops: [
                                0.5,
                                1
                              ], transform: GradientRotation(120)),
                              style: MyTextStyle.liveStreamTextButton.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.5)),
                          const SizedBox(height: 10),
                          Text(
                            MyString.contentNoFolows,
                            style: MyTextStyle.body1.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF333333)),
                          )
                        ],
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}

class ChildIdolComponet extends StatelessWidget {
  final RoomModel roomModel;
  const ChildIdolComponet({super.key, required this.roomModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, top: 20, bottom: 10, right: 10),
      decoration: const BoxDecoration(
          border:
              Border(bottom: BorderSide(width: 1, color: Color(0xFFDDDDDD)))),
      child: ButtonNotClickMulti(
        onTap: () {
          if (roomModel.roomStatus == RoomStatus.open) {
            context.push(MainRouterPath.routerLiveStream, extra: roomModel);
          }
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                      gradient: (roomModel.roomStatus == RoomStatus.open)
                          ? const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [Color(0xFF952CFD), Color(0xFFFD649B)])
                          : null,
                      borderRadius: BorderRadius.circular(39)),
                  child: Center(
                    child: SizedBox(
                      width: 70,
                      height: 70,
                      child: AvarNormal(
                        avar: roomModel.avatarPath ?? '',
                        isCircle: true,
                      ),
                    ),
                  ),
                ),
                (roomModel.roomStatus == RoomStatus.open)
                    ? GradientText("LIVE*",
                        gradient: const LinearGradient(colors: [
                          Color(0xFFa136f0),
                          Color(0xFFe278b1),
                        ], stops: [
                          0.5,
                          1
                        ], transform: GradientRotation(120)),
                        style: MyTextStyle.liveStreamTextButton.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            height: 1.5))
                    : const SizedBox(height: 15)
              ],
            ),
            const SizedBox(width: 25),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.only(
                        left: 15, right: 15, top: 3, bottom: 3),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        color: const Color(0xFFDE97FF),
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(
                      roomModel.idolName ?? "",
                      style: MyTextStyle.body1.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF333333)),
                    ),
                  ),
                  Stack(
                    children: [
                      CustomPaint(
                        painter: Painter(),
                        child: const SizedBox(
                          width: 40,
                          height: 40,
                        ),
                      ),
                      Container(
                        height: 40,
                        decoration: const BoxDecoration(
                            color: Color(0xFFF7E8FA),
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        padding:
                            const EdgeInsets.only(left: 10, right: 10, top: 10),
                        child: Text(roomModel.content ?? "",
                            style: MyTextStyle.body1.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF333333))),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class Painter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    paint.color = const Color(0xFFF7E8FA);
    path = Path();
    path.moveTo(0, 40);
    path.lineTo(0, 40);
    path.lineTo(20, 30);
    path.lineTo(15, 5);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
