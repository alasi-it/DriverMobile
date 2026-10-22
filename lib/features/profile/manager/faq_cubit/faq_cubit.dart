import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/features/profile/data/data_source/profile_local_data_source.dart';
import 'package:isnad_worker/features/profile/data/model/faq_model.dart';

part 'faq_state.dart';

class FaqCubit extends Cubit<FaqState> {
  FaqCubit({ProfileLocalDataSource? dataSource})
    : _dataSource = dataSource ?? ProfileLocalDataSource(),
      super(FaqLoading());

  final ProfileLocalDataSource _dataSource;

  Future<void> getFaqs() async {
    emit(FaqLoading());
    try {
      emit(FaqLoaded(await _dataSource.getFaqs()));
    } catch (e) {
      emit(FaqError(e.toString()));
    }
  }
}
