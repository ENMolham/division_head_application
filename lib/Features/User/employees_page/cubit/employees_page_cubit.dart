import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Model/employees_page_entity.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Repostry/basereposotry_employees_page.dart';
import 'package:division_head_application/trash/fak_employees_page_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'employees_page_state.dart';
part 'employees_page_cubit.freezed.dart';

@injectable
class EmployeesPageCubit extends Cubit<EmployeesPageState> {
  EmployeesPageCubit(this._baseReposotryemployeesPage)
    : super(const EmployeesPageState.initial());

  final BaseReposotryemployeesPage _baseReposotryemployeesPage;

  Future<void> emitemployeesPage() async {
    emit(const EmployeesPageState.loading());
    if (isClosed) return;
    final response = await _baseReposotryemployeesPage.employeesPage();
    response.fold((l) => emit(EmployeesPageState.error(l)), (r) {
      emit(EmployeesPageState.success(r));
    });
  }

  Future<void> fakEmitemployeesPage() async {
    emit(const EmployeesPageState.loading());
    if (isClosed) return;
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(EmployeesPageState.success(fakemployeesPageEntity));
    return;
  }
}
