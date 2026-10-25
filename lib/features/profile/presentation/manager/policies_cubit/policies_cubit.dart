import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/features/profile/data/data_source/profile_local_data_source.dart';
import 'package:isnad_worker/features/profile/data/model/policy_section_model.dart';

part 'policies_state.dart';

class PoliciesCubit extends Cubit<PoliciesState> {
  PoliciesCubit({ProfileLocalDataSource? dataSource})
    : _dataSource = dataSource ?? ProfileLocalDataSource(),
      super(PoliciesLoading());

  final ProfileLocalDataSource _dataSource;

  Future<void> getPolicies() async {
    emit(PoliciesLoading());
    try {
      emit(PoliciesLoaded(await _dataSource.getPolicies()));
    } catch (e) {
      emit(PoliciesError(e.toString()));
    }
  }
}
