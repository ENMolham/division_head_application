import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Model/employees_page_entity.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Repostry/basereposotry_employees_page.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Web%20Service/transactions_page_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotryemployeesPage)
class EmployeesPageReposotryImpl implements BaseReposotryemployeesPage {
  final NetworkInfo _networkInfo;
  final EmployeesPageWebService _employeesPageWebService;

  EmployeesPageReposotryImpl({
    required NetworkInfo networkInfo,
    required EmployeesPageWebService employeesPageWebService,
  }) : _networkInfo = networkInfo,
       _employeesPageWebService = employeesPageWebService;

  @override
  Future<Either<NetworkExceptions, EmployeesPageEntity>> employeesPage() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _employeesPageWebService.employeesPage();
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
