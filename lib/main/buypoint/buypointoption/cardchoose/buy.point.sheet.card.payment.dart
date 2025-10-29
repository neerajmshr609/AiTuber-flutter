import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/assets/image.asset.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/constants/strings/string.content.dart';
import 'package:ivy_influencer/main/buypoint/buypointoption/buy.point.choose.method.cubit.dart';

class BuyPointSheetCardInfo extends StatelessWidget {
  const BuyPointSheetCardInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<BuyPointListChooseMethodCubit>().keyForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(StringContent.paymentTitleNameUserCard),
          const SizedBox(
            height: 2,
          ),
          MyCustomFormField(
              errorTop: false,
              validator: context
                  .read<BuyPointListChooseMethodCubit>()
                  .validateCardName,
              decoration: InputDecoration(
                  fillColor: const Color(0xFFDADADA).withOpacity(0.3),
                  filled: true,
                  hintText: StringContent.paymentHintNameUserCard,
                  isCollapsed: true,
                  border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.all(10)),
              editingController: context
                  .read<BuyPointListChooseMethodCubit>()
                  .cardNameController),
          const SizedBox(
            height: 8,
          ),
          Text(StringContent.paymentTitleNumberCard),
          const SizedBox(
            height: 2,
          ),
          MyCustomFormField(
              errorTop: false,
              maxLength: 19,
              validator: context
                  .read<BuyPointListChooseMethodCubit>()
                  .validateCardNumber,
              keyboardType: TextInputType.number,
              onChanged: context
                  .read<BuyPointListChooseMethodCubit>()
                  .onChangeCardNumber,
              decoration: InputDecoration(
                  fillColor: const Color(0xFFDADADA).withOpacity(0.3),
                  filled: true,
                  counterText: "",
                  suffixIcon: Row(
                    children: [
                      Image.asset(
                        MyImageAsset.visaCardLogo,
                        width: 35,
                        height: 20,
                        fit: BoxFit.fill,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Image.asset(
                        MyImageAsset.masterCardLogo,
                        width: 30,
                        height: 20,
                        fit: BoxFit.fill,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Image.asset(
                        MyImageAsset.amexCardLogo,
                        width: 20,
                        height: 20,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                  suffixIconConstraints:
                      const BoxConstraints.expand(height: 20, width: 120),
                  hintText: StringContent.paymentHintNumberCard,
                  isCollapsed: true,
                  border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.all(10)),
              editingController: context
                  .read<BuyPointListChooseMethodCubit>()
                  .cardNumberNameController),
          const SizedBox(
            height: 8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(StringContent.paymentTitleDateValidateUserCard),
                    const SizedBox(
                      height: 2,
                    ),
                    MyCustomFormField(
                        errorTop: false,
                        maxLength: 5,
                        validator: context
                            .read<BuyPointListChooseMethodCubit>()
                            .validateCardDate,
                        keyboardType:
                            const TextInputType.numberWithOptions(signed: true),
                        onChanged: context
                            .read<BuyPointListChooseMethodCubit>()
                            .onChangeDate,
                        decoration: InputDecoration(
                            fillColor: const Color(0xFFDADADA).withOpacity(0.3),
                            filled: true,
                            counterText: '',
                            hintText:
                                StringContent.paymentHintDateValidateUserCard,
                            isCollapsed: true,
                            border: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.all(10)),
                        editingController: context
                            .read<BuyPointListChooseMethodCubit>()
                            .cardValidateController),
                  ],
                ),
              ),
              const SizedBox(
                width: 35,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(StringContent.paymentTitleCvCUserCard),
                    const SizedBox(
                      height: 2,
                    ),
                    MyCustomFormField(
                        errorTop: false,
                        validator: context
                            .read<BuyPointListChooseMethodCubit>()
                            .validateCardCvc,
                        hintText: '',
                        maxLength: 3,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            fillColor: const Color(0xFFDADADA).withOpacity(0.3),
                            filled: true,
                            counterText: '',
                            hintText: StringContent.paymentHintCvCUserCard,
                            isCollapsed: true,
                            border: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.all(10)),
                        editingController: context
                            .read<BuyPointListChooseMethodCubit>()
                            .cardCvcController),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
