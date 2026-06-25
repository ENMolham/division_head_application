import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Repostry/basereposotry_employee_detailes_page.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Web%20Service/employee_detailes_page_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotryemployeeDetailesPage)
class EmployeeDetailesPageReposotryImpl
    implements BaseReposotryemployeeDetailesPage {
  final NetworkInfo _networkInfo;
  final EmployeeDetailesPageWebService _employeeDetailesPageWebService;

  EmployeeDetailesPageReposotryImpl({
    required NetworkInfo networkInfo,
    required EmployeeDetailesPageWebService employeeDetailesPageWebService,
  }) : _networkInfo = networkInfo,
       _employeeDetailesPageWebService = employeeDetailesPageWebService;

  @override
  Future<Either<NetworkExceptions, EmployeeDetailesPageEntity>>
  employeeDetailesPage(String idEmployee) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _employeeDetailesPageWebService
            .employeeDetailesPage(idEmployee);
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
