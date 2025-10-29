// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';
import 'package:ivy_influencer/main/livestream/comment/comment.list.cubit.dart';
import 'package:models/models.dart';

import '../../../constants/avar.with.type.contact.dart';
import '../../../constants/list.load.state.dart';

class CommentComponent extends StatelessWidget {
  const CommentComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommentListCubit, ListLoadState<CommentLiveStreamModel>>(
      builder: (context, state) {
        var listComment = state.list;
        return ListView.separated(
          reverse: true,
          controller: context.read<CommentListCubit>().scrollController,
          itemBuilder: (BuildContext context, int index) {
            var comment = listComment[index];
            return ChildComment(comment, index);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              height: 10,
            );
          },
          padding: EdgeInsets.zero,
          itemCount: listComment.length,
        );
      },
    );
  }
}

class ChildComment extends StatelessWidget {
  final CommentLiveStreamModel comment;
  final int index;
  const ChildComment(this.comment, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(
        width: 10,
      ),
      SizedBox(
          width: 25,
          height: 25,
          child: AvarNormal(avar: comment.avarPath, isCircle: true)),
      const SizedBox(
        width: 10,
      ),
      Expanded(
          child: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: comment.type == TypeComment.noti
            ? Text(
                "${comment.name ?? ""}${comment.comment ?? ""}",
                style: MyTextStyle.body1.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                    shadows: [
                      BoxShadow(
                        color: Colors.white,
                        spreadRadius: 0,
                        blurRadius: 3,
                        offset: Offset(0, 0),
                      ),
                    ]),
              )
            : Text.rich(
                TextSpan(
                    text: comment.name,
                    style: MyTextStyle.body1.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF7000FF),
                        shadows: [
                          BoxShadow(
                            color: Colors.white,
                            spreadRadius: 0,
                            blurRadius: 2,
                            offset: Offset(0, 0),
                          )
                        ]),
                    children: [
                      const WidgetSpan(
                          child: SizedBox(
                        width: 8,
                      )),
                      TextSpan(
                          text: comment.comment,
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              color: Colors.white,
                              shadows: [
                                BoxShadow(
                                  color: Colors.white,
                                  spreadRadius: 0,
                                  blurRadius: 4,
                                  offset: Offset(0, 0),
                                ),
                              ]))
                    ]),
              ),
      )),
    ]);
  }
}
