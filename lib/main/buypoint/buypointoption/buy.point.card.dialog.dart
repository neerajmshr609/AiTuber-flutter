// // ignore_for_file: use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
// import 'package:ivy_influencer/constants/my.dialog.dart';
// import 'package:models/models.dart';

// import '../buy.point.cubit.dart';

// class BuyPointCardDialog extends StatelessWidget {
//   final BuyPointCubit pointCubit;
//   final BuyPointOptionModel option;
//   const BuyPointCardDialog(this.pointCubit, this.option, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MyDialog(
//         child: Container(
//       decoration: BoxDecoration(
//           color: Colors.black, borderRadius: BorderRadius.circular(9)),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           CardFormField(
//             countryCode: 'US',
//             onCardChanged: (details) async {
//               if (details?.complete ?? false) {
//                 await pointCubit.buyPoint(
//                   option,
//                 );
//                 Navigator.of(context).pop();
//               }
//             },
//             style: CardFormStyle(
//               borderColor: Colors.blueGrey,
//               textColor: Colors.white,
//               placeholderColor: Colors.blue,
//             ),
//           ),
//           const SizedBox(
//             height: 10,
//           )
//         ],
//       ),
//     ));
//   }
// }
