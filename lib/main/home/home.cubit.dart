// ignore_for_file: unused_field
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ivy_influencer/constants/list.load.state.dart';
import 'package:repository_home/home.repository.dart';

import 'home.cubit.state.dart';

class HomeCubit extends Cubit<HomeCubitState> {
  final HomeRepository homeRepository;
  final ScrollController scrollController = ScrollController();

  HomeCubit({HomeRepository? homeRepository})
      : homeRepository = homeRepository ?? HomeRepository(),
        super(const HomeCubitState(
            status: HomeStatus.initial,
            dataLivestreamSchedule: [],
            dateSchedule: '',
            isFullStartStatus: IsFullStatus.havemore,
            isFullEndStatus: IsFullStatus.havemore)) {
    scrollController.addListener(_onScroll);
    getData();
  }
  Future<void> _onScroll() async {
    if (state.status == HomeStatus.loading) {
      return;
    }

    if ((scrollController.position.extentAfter < 100) && (scrollController.position.extentBefore > 0)) {
      if (state.status != HomeStatus.loadMore && state.isFullStartStatus != IsFullStatus.isfull) {
        emit(state.copyWith(status: HomeStatus.loadMore));
        var data = await homeRepository.getLivestreamScheduleAfter(startAfterDoc: state.startAfterDoc);
        if (data.data.isEmpty) {
          emit(state.copyWith(status: HomeStatus.success, isFullStartStatus: IsFullStatus.isfull, startAfterDoc: null));
        } else {
          emit(state.copyWith(
              status: HomeStatus.success,
              startAfterDoc: data.startAfterDoc,
              dataLivestreamSchedule: [...state.dataLivestreamSchedule, ...data.data]));
        }
      }
    }
    if (scrollController.position.extentBefore < 200) {
      if (state.status != HomeStatus.loadMore && state.isFullEndStatus != IsFullStatus.isfull && state.endBeforeDoc != null) {
        emit(state.copyWith(status: HomeStatus.loadMore));
        var data = await homeRepository.getLivestreamScheduleEnd(endBeforeDoc: state.endBeforeDoc);
        if (data.data.isEmpty) {
          emit(state.copyWith(status: HomeStatus.success, isFullEndStatus: IsFullStatus.isfull, endBeforeDoc: null));
        } else {
          var currentPosition = scrollController.position.pixels;
          emit(state.copyWith(status: HomeStatus.success, endBeforeDoc: data.endBeforeDoc, dataLivestreamSchedule: [
            ...data.data,
            ...state.dataLivestreamSchedule,
          ]));
          scrollController.jumpTo((140 * data.data.length + currentPosition).toDouble());
        }
      }
    }
  }

  getData() async {
    try {
      emit(state.copyWith(
          status: HomeStatus.loading,
          isFullStartStatus: IsFullStatus.havemore,
          isFullEndStatus: IsFullStatus.havemore,
          startAfterDoc: null,
          endBeforeDoc: null,
          dataLivestreamSchedule: []));
      var firstSchedule = await homeRepository.getFirstSchedule();
      if (firstSchedule.data.isNotEmpty) {
        var data = await homeRepository.getLivestreamScheduleAfter(startAfterDoc: firstSchedule.startAfterDoc);
        String date = await homeRepository.getDateSchedule();
        var dataLivstreamed = await homeRepository.getLivestreamScheduleEnd(endBeforeDoc: firstSchedule.endBeforeDoc);
        if (dataLivstreamed.data.isNotEmpty) {
          emit(state.copyWith(
              status: HomeStatus.success,
              dataLivestreamSchedule: [...dataLivstreamed.data, ...firstSchedule.data, ...data.data],
              startAfterDoc: data.startAfterDoc,
              endBeforeDoc: dataLivstreamed.endBeforeDoc,
              dateSchedule: date));
          scrollController.jumpTo((140 * dataLivstreamed.data.length).toDouble());
        } else {
          emit(state.copyWith(
              status: HomeStatus.success,
              dataLivestreamSchedule: [...firstSchedule.data, ...data.data],
              startAfterDoc: data.startAfterDoc,
              endBeforeDoc: firstSchedule.endBeforeDoc,
              dateSchedule: date));
          scrollController.jumpTo(0);
        }
      } else {
        var data = await homeRepository.getLivestreamScheduleAfter();
        String date = await homeRepository.getDateSchedule();
        emit(state.copyWith(
            status: HomeStatus.success,
            dataLivestreamSchedule: [...firstSchedule.data, ...data.data],
            startAfterDoc: data.startAfterDoc,
            dateSchedule: date));
        scrollController.jumpTo(0);
      }
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.success));
    }
  }
}
