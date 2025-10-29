import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/formfield/my.custom.form.field.dart';
import 'package:ivy_influencer/main/livestream/comment/comment.cubit.dart';

class TextInputLiveStream extends StatelessWidget {
  const TextInputLiveStream({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<CommentCubit>().keyForm,
      child: MyCustomFormField(
        validator: context.read<CommentCubit>().validate,
        autovalidateMode: AutovalidateMode.disabled,
        editingController: context.read<CommentCubit>().controllerComment,
        style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.0),
        hintText: 'コメントを送ろう',
        hintStyle:
            const TextStyle(color: Colors.white, fontSize: 12, height: 1.0),
        decoration: InputDecoration(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.all(15),
            isCollapsed: true,
            fillColor: Colors.black.withOpacity(0.6),
            filled: true,
            hintText: 'コメントを送ろう',
            hintStyle: const TextStyle(
                color: Colors.white, fontSize: 12, height: 1.0)),
        focusNode: context.read<CommentCubit>().commentFoucus,
      ),
    );
  }
}
