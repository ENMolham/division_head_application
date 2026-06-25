import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Model/employees_page_entity.dart';
import 'package:injectable/injectable.dart';

abstract class EmployeesPageWebService {
  Future<EmployeesPageEntity> employeesPage();
}

@Singleton(as: EmployeesPageWebService)
class EmployeesPageWebServiceImpl implements EmployeesPageWebService {
  final ApiConsumer _apiConsumer;

  EmployeesPageWebServiceImpl(this._apiConsumer);

  @override
  Future<EmployeesPageEntity> employeesPage() async {
    final response = await _apiConsumer.get(EndPoints.employeesPageUrl);
    return EmployeesPageEntity.fromJson(response);
  }
}
