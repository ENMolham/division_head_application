part of 'employees_page_cubit.dart';

@freezed
class EmployeesPageState with _$EmployeesPageState {
  const factory EmployeesPageState.initial() = _Initial;
  const factory EmployeesPageState.loading() = _Loading;
  const factory EmployeesPageState.success(
    EmployeesPageEntity employeesPageEntity,
  ) = _Success;
  const factory EmployeesPageState.error(NetworkExceptions networkExceptions) =
      _Error;
}
