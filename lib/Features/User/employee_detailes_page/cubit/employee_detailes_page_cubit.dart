import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Repostry/basereposotry_employee_detailes_page.dart';
import 'package:division_head_application/trash/fak_employee_detailes_page_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'employee_detailes_page_state.dart';
part 'employee_detailes_page_cubit.freezed.dart';

@injectable
class EmployeeDetailesPageCubit extends Cubit<EmployeeDetailesPageState> {
  EmployeeDetailesPageCubit(this._baseReposotryemployeeDetailesPage)
    : super(const EmployeeDetailesPageState.initial());

  final BaseReposotryemployeeDetailesPage _baseReposotryemployeeDetailesPage;

  Future<void> emitemployeeDetailesPage(String idEmployee) async {
    emit(const EmployeeDetailesPageState.loading());
    if (isClosed) return;
    final response = await _baseReposotryemployeeDetailesPage
        .employeeDetailesPage(idEmployee);
    response.fold((l) => emit(EmployeeDetailesPageState.error(l)), (r) {
      emit(EmployeeDetailesPageState.success(r));
    });
  }

  Future<void> fakEmitemployeeDetailesPage(String idEmployee) async {
    emit(const EmployeeDetailesPageState.loading());
    if (isClosed) return;
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(EmployeeDetailesPageState.success(fakemployeeDetailesPageEntity));
    return;
  }
}
