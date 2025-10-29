import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/register/register.cubit.dart';

import '../register.cubit.state.dart';

class StepComponent extends StatelessWidget {
  const StepComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterCubitState>(
      builder: (context, state) {
        var currentPage = state.currentPage;
        return SizedBox(
          height: 30,
          width: 150,
          child: Stack(
            children: [
              Column(
                children: [
                  const Expanded(child: SizedBox.shrink()),
                  Expanded(
                      child: Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      height: 2,
                      decoration:  BoxDecoration(
                          shape: BoxShape.rectangle, color:  
                                currentPage == 0 ? Colors.white : MyColor.otherDanger),
                    ),
                  ))
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Expanded(
                          child: Text(
                        'STEP 1',
                        style: MyTextStyle.body3.copyWith(color: MyColor.otherDanger),
                      )),
                      Expanded(
                          child: Container(
                        height: 10,
                        width: 10,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: MyColor.otherDanger),
                      ))
                    ],
                  ),
                  Column(
                    children: [
                      Expanded(
                          child: Text(
                        'STEP 2',
                        style: MyTextStyle.body3.copyWith(
                            color:
                                currentPage == 0 ? Colors.white : MyColor.otherDanger),
                      )),
                      Expanded(
                          child: Container(
                        height: 10,
                        width: 10,
                        decoration:  BoxDecoration(
                            shape: BoxShape.circle, color: currentPage == 0 ? Colors.white : MyColor.otherDanger),
                      ))
                    ],
                  ),
                ],
              ),
              
            ],
          ),
        );
      },
    );
  }
}
