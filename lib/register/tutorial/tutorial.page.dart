// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/register/tutorial/component/button.click.continue.dart';
import 'tutorial.cubit.dart';
import 'tutorial.cubit.state.dart';

class TutorialPage extends StatelessWidget {
  const TutorialPage({super.key});

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    double heightScreen = MediaQuery.of(context).size.height;
    double widthIdol = 0;
    double heightIdol = 0;
    double widthHead = 0;
    double heightHead = 0;
    if (widthScreen / heightScreen < 0.5) {
      widthIdol = widthScreen;
      heightIdol = widthIdol * 1.167;
      widthHead = widthScreen;
      heightHead = widthHead * 0.637;
    } else {
      heightIdol = heightScreen * 0.572;
      widthIdol = heightIdol / 1.167;
      heightHead = heightScreen * 0.3;
      widthHead = heightHead / 0.637;
    }
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        body: Container(
          width: widthScreen,
          height: heightScreen,
          decoration: const BoxDecoration(color: Color(0xFFfbd4e2)),
          child: BlocBuilder<TutorialCubit, TutorialCubitState>(
            buildWhen: (previous, current) =>
                (previous.listTutorial != current.listTutorial) ||
                (previous.currentPage != current.currentPage),
            builder: (context, state) {
              return BlocBuilder<TutorialCubit, TutorialCubitState>(
                builder: (context, state) {
                  return (state.listTutorial.isNotEmpty)
                      ? Stack(
                          children: [
                            Positioned.fill(
                              child: PageView(
                                controller: context
                                    .read<TutorialCubit>()
                                    .pageController,
                                onPageChanged:
                                    context.read<TutorialCubit>().scrollToPage,
                                children: [
                                  for (var element in state.listTutorial)
                                    Column(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.only(
                                              left: 22, right: 11, top: 20),
                                          width: widthHead,
                                          height: heightHead,
                                          child: CachedNetworkImage(
                                            imageUrl: element.head ?? "",
                                            fit: BoxFit.contain,
                                            errorWidget:
                                                (context, url, error) =>
                                                    Container(),
                                            placeholder: (context, url) =>
                                                const Center(
                                                    child:
                                                        CircularProgressIndicator()),
                                          ),
                                        ),
                                        Container(
                                          width: widthIdol,
                                          height: heightIdol - widthIdol / 22,
                                          margin: (state.currentPage == 0)
                                              ? EdgeInsets.only(
                                                  left: widthIdol / 22)
                                              : EdgeInsets.only(
                                                  right: widthIdol / 22),
                                          child: CachedNetworkImage(
                                            imageUrl: element.content ?? "",
                                            fit: BoxFit.fill,
                                            errorWidget:
                                                (context, url, error) =>
                                                    Container(),
                                            placeholder: (context, url) =>
                                                const Center(
                                                    child:
                                                        CircularProgressIndicator()),
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                            Positioned.fill(
                                child: Container(
                              margin: EdgeInsets.only(
                                  top: heightHead +
                                      heightIdol -
                                      widthIdol / 22 +
                                      20),
                              child: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 5, bottom: 10),
                                    height: 8,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        for (var elementTutorial
                                            in state.listTutorial)
                                          Container(
                                            margin: const EdgeInsets.only(
                                                left: 5, right: 5),
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                color: elementTutorial ==
                                                        state.listTutorial[
                                                            state.currentPage]
                                                    ? Colors.white
                                                    : const Color(0xFFFFFFFF)
                                                        .withOpacity(0.4)),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      (state.currentPage ==
                                              state.listTutorial.length - 1)
                                          ? ButtonClickContinueTutorial(
                                              onTap: () {
                                                context
                                                    .read<TutorialCubit>()
                                                    .goToNext();
                                              },
                                            )
                                          : const SizedBox(
                                              height: 20,
                                            ),
                                    ],
                                  )
                                ],
                              ),
                            ))
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const SizedBox(height: 30),
                            Expanded(child: Container()),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 40, bottom: 20),
                              child: ButtonClickContinueTutorial(
                                onTap: () {
                                  context.read<TutorialCubit>().goHome();
                                },
                              ),
                            )
                          ],
                        );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
