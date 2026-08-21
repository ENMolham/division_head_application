import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Model/division_section_entity.dart';
import 'package:injectable/injectable.dart';

abstract class DivisionSectionWebService {
  Future<DivisionSectionEntity> divisionSection();
}

@Singleton(as: DivisionSectionWebService)
class DivisionSectionWebServiceImpl implements DivisionSectionWebService {
  final ApiConsumer _apiConsumer;

  DivisionSectionWebServiceImpl(this._apiConsumer);

  @override
  Future<DivisionSectionEntity> divisionSection() async {
    final response = await _apiConsumer.get(EndPoints.divisionPerformanceUrl);
    return DivisionSectionEntity.fromJson(response);
  }
}
