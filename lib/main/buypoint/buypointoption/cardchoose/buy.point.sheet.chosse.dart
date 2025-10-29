// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/button.dropdown.dart';
import 'package:ivy_influencer/constants/button.not.click.multi.dart';
import 'package:ivy_influencer/constants/gradient/my.gradient.dart';
import 'package:ivy_influencer/constants/strings/string.asset.dart';
import 'package:ivy_influencer/constants/strings/string.content.dart';
import 'package:ivy_influencer/main/buypoint/buy.point.cubit.dart';
import 'package:models/models.dart';

import '../../buy.point.list.method.cubit.dart';
import '../buy.point.choose.method.cubit.dart';
import 'buy.point.sheet.card.payment.dart';

// class BuyPointSheetChoose extends StatelessWidget {
//   final BuildContext contextParent;
//   final BuyPointOptionModel option;
//   final GiftLiveStreamModel giftLiveStreamModel;
//   const BuyPointSheetChoose(
//       this.contextParent, this.option, this.giftLiveStreamModel,
//       {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding:  EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20, top: 16, left: 20, right: 20),
//       decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(10))),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 6),
//             child: PlatformPayButton(
//               borderRadius: 2,
//               onPressed: () {
//                 contextParent
//                     .read<BuyPointCubit>()
//                     .buyPointPlatformPayment(option, giftLiveStreamModel);
//               },
//             ),
//           ),
//           const SizedBox(
//             height: 18,
//           ),
//           Row(
//             children: [
//               const Expanded(
//                   child: Divider(
//                 color: Color(0xFF424242),
//                 height: 1,
//                 thickness: 1,
//               )),
//               const SizedBox(
//                 width: 4,
//               ),
//               Text(MyString.paymentByCard),
//               const SizedBox(
//                 width: 4,
//               ),
//               const Expanded(
//                   child: Divider(
//                 color: Color(0xFF424242),
//                 height: 1,
//                 thickness: 1,
//               )),
//             ],
//           ),
//           const SizedBox(
//             height: 16,
//           ),
//           Text(StringContent.paymentTitleListCard),
//           const SizedBox(
//             height: 2,
//           ),
//           BlocBuilder<BuyPointListMethodCubit, List<PaymentMethodModel>>(
//             builder: (context, state) {
//               return BlocBuilder<BuyPointListChooseMethodCubit,
//                   PaymentMethodModel>(
//                 builder: (context, methodChoose) {
//                   return ButtonDropdown<PaymentMethodModel>(
//                     selectedItem: methodChoose.id == null
//                         ? state.firstWhere((element) => element.id == null)
//                         : methodChoose,
//                     childs: state
//                         .map((e) => DropdownMenuItem<PaymentMethodModel>(
//                             value: e,
//                             child: e.id == null
//                                 ? Text(
//                                     StringContent.paymentMethodStringHint,
//                                     style: const TextStyle(
//                                         color: Color(0xFF999999)),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   )
//                                 : Text(
//                                     '**** **** **** ${e.data?.last4 ?? ''}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   )))
//                         .toList(),
//                     items: state,
//                     callback: (value) {
//                       context
//                           .read<BuyPointListChooseMethodCubit>()
//                           .updatePaymentMethod(value);
//                     },
//                   );
//                 },
//               );
//             },
//           ),
//           const SizedBox(
//             height: 8,
//           ),
//           const BuyPointSheetCardInfo(),
//           const SizedBox(
//             height: 18,
//           ),
//           ButtonNotClickMulti(
//               onTap: () {
//                 contextParent
//                     .read<BuyPointCubit>()
//                     .checkBuyPoint(option, giftLiveStreamModel, context.read<BuyPointListChooseMethodCubit>());
//               },
//               child: Container(
//                 height: 50,
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                     gradient: MyGradient.gradientMain,
//                     borderRadius: BorderRadius.circular(26)),
//                 child: const Text(MyString.btnBuyPoint,
//                     style: TextStyle(color: Colors.white)),
//               ))
//           // ButtonNotClickMulti(
//           //     onTap: () async {
//           //       Stripe.instance.dangerouslyUpdateCardDetails(
//           //         CardDetails(
//           //           number: '4242424242424242',
//           //           cvc: '141',
//           //           expirationMonth: 12,
//           //           expirationYear: 25,
//           //         ),
//           //       );
//           //       await contextParent
//           //           .read<BuyPointCubit>()
//           //           .buyPoint(option, giftLiveStreamModel);
//           //       // await buyPointCubit.buyPointWithPaymentMethod(
//           //       //     option, giftLiveStreamModel);
//           //       context.pop();
//           //     },
//           //     child: const Text('use card used')),
//           // const Divider(
//           //   height: 1,
//           //   thickness: 1,
//           // ),
//           // ButtonNotClickMulti(
//           //     onTap: () {
//           //       context.pop();
//           //       Stripe.instance.dangerouslyUpdateCardDetails(
//           //         CardDetails(
//           //           number: '4242424242424242',
//           //           cvc: '141',
//           //           expirationMonth: 12,
//           //           expirationYear: 25,
//           //         ),
//           //       );
//           //       // showDialog(
//           //       //     context: context,
//           //       //     builder: (context1) => BuyPointCardDialog(
//           //       //         buyPointCubit, option, giftLiveStreamModel));
//           //     },
//           //     child: const Text('use another card')),
//           // const Divider(
//           //   height: 1,
//           //   thickness: 1,
//           // ),
//           // ButtonNotClickMulti(
//           //     onTap: () {
//           //       context.pop();
//           //     },
//           //     child: const Text('cancel')),
//         ],
//       ),
//     );
//   }
// }
