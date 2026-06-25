import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:injectable/injectable.dart';

abstract class EmployeeDetailesPageWebService {
  Future<EmployeeDetailesPageEntity> employeeDetailesPage(String idEmployee);
}

@Singleton(as: EmployeeDetailesPageWebService)
class EmployeeDetailesPageWebServiceImpl
    implements EmployeeDetailesPageWebService {
  final ApiConsumer _apiConsumer;

  EmployeeDetailesPageWebServiceImpl(this._apiConsumer);

  @override
  Future<EmployeeDetailesPageEntity> employeeDetailesPage(
    String idEmployee,
  ) async {
    final response = await _apiConsumer.post(
      EndPoints.employeeDetailesPageUrl,
      body: {"idEmployee": idEmployee},
    );
    return EmployeeDetailesPageEntity.fromJson(response);
  }
}
