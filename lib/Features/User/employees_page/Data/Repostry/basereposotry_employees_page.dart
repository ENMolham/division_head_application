import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Model/employees_page_entity.dart';

abstract class BaseReposotryemployeesPage {
  Future<Either<NetworkExceptions, EmployeesPageEntity>> employeesPage();
}
