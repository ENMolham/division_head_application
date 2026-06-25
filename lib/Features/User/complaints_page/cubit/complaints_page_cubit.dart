import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Model/complaints_page_entity.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Repostry/basereposotry_complaints_page.dart';
import 'package:division_head_application/trash/fak_complaints_page_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'complaints_page_state.dart';
part 'complaints_page_cubit.freezed.dart';

@injectable
class ComplaintsPageCubit extends Cubit<ComplaintsPageState> {
  ComplaintsPageCubit(this._baseReposotrycomplaintsPage)
    : super(const ComplaintsPageState.initial());

  final BaseReposotrycomplaintsPage _baseReposotrycomplaintsPage;

  Future<void> emitcomplaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  ) async {
    emit(const ComplaintsPageState.loading());
    if (isClosed) return;
    final response = await _baseReposotrycomplaintsPage.complaintsPage(
      search,
      selectedTypeComplaint,
      selectedStatus,
      selectedDay,
      selectedMonth,
      selectedYear,
    );
    response.fold((l) => emit(ComplaintsPageState.error(l)), (r) {
      emit(ComplaintsPageState.success(r));
    });
  }

  Future<void> fakEmitcomplaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  ) async {
    emit(const ComplaintsPageState.loading());
    if (isClosed) return;
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(ComplaintsPageState.success(fakcomplaintsPageEntity));
    return;
  }
}
