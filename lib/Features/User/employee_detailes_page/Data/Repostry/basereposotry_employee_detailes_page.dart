import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';

abstract class BaseReposotryemployeeDetailesPage {
  Future<Either<NetworkExceptions, EmployeeDetailesPageEntity>>
  employeeDetailesPage(String idEmployee);
}
