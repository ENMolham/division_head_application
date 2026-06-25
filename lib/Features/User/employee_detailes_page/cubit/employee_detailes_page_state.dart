part of 'employee_detailes_page_cubit.dart';

@freezed
class EmployeeDetailesPageState with _$EmployeeDetailesPageState {
  const factory EmployeeDetailesPageState.initial() = _Initial;
  const factory EmployeeDetailesPageState.loading() = _Loading;
  const factory EmployeeDetailesPageState.success(
    EmployeeDetailesPageEntity employeeDetailesPageEntity,
  ) = _Success;
  const factory EmployeeDetailesPageState.error(
    NetworkExceptions networkExceptions,
  ) = _Error;
}
