// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/boxshadown/box.shadown.dart';
import 'package:ivy_influencer/constants/convert/number.convert.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:models/models.dart';

import '../../../constants/button.not.click.multi.dart';
import '../../../constants/gradient/my.gradient.dart';
import '../buy.point.cubit.dart';
import 'buy.point.option.cubit.dart';

class BuyPointOption extends StatelessWidget {
  const BuyPointOption({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BuyPointOptionCubit, ListLoadState<BuyPointOptionModel>>(
      builder: (context, state) {
        var options = state.list;
        return ListView.separated(
          padding: const EdgeInsets.all(20),
          controller: context.read<BuyPointOptionCubit>().scrollController,
          itemCount: options.length,
          itemBuilder: (context, index) {
            var option = options[index];
            return BuyPointChild(
                option: option);
          },
          separatorBuilder: (context, index) {
            return const Divider(
              height: 1,
              thickness: 1,
            );
          },
        );
      },
    );
  }
}

class BuyPointChild extends StatelessWidget {
  final BuyPointOptionModel option;

  const BuyPointChild(
      {super.key, required this.option});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (option.getListTags().isNotEmpty)
                    ? Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              children: [
                                for (var element in option.getListTags())
                                  Container(
                                    margin: const EdgeInsets.only(
                                        bottom: 3, right: 5),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 1, horizontal: 5),
                                    decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Text(
                                      element,
                                      style: MyTextStyle.body2.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
                Row(
                  children: [
                    Image.asset(
                      MyImageAsset.iconCoin,
                      width: 30,
                      height: 30,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(option.coin?.toInt().toString() ?? '',
                        style: MyTextStyle.heading5
                            .copyWith(fontWeight: FontWeight.w500)),
                    option.bonus != null && option.bonus! > 0
                        ? Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text.rich(
                                  TextSpan(
                                      text:
                                          '+${option.bonus?.toInt().toString()}',
                                      children: [
                                        TextSpan(
                                            text: MyString.pointBonus,
                                            style: MyTextStyle.heading5
                                                .copyWith(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black))
                                      ]),
                                  style: MyTextStyle.body1.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.red,
                                      fontSize: 14)),
                            ),
                          )
                        : const SizedBox.shrink()
                  ],
                ),
              ],
            ),
          ),
          ButtonNotClickMulti(
              onTap: () async {
                context
                    .read<BuyPointCubit>()
                    .purchaseProduct(option.productId ??"");
              },
              child: Container(
                width: 85,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    boxShadow: const [MyBoxShadow.shadow02],
                    gradient: MyGradient.gradientMain,
                    borderRadius: BorderRadius.circular(16)),
                child: Text(
                    '¥ ${(option.price != null) ? formatNumber(option.price!.toInt()) : "0"}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
              )),
        ],
      ),
    );
  }
}
