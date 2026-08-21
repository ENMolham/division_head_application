import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Model/complaints_section_entity.dart';
import 'package:injectable/injectable.dart';

abstract class ComplaintsSectionWebService {
  Future<ComplaintsSectionEntity> complaintsSection();
}

@Singleton(as: ComplaintsSectionWebService)
class ComplaintsSectionWebServiceImpl implements ComplaintsSectionWebService {
  final ApiConsumer _apiConsumer;

  ComplaintsSectionWebServiceImpl(this._apiConsumer);

  @override
  Future<ComplaintsSectionEntity> complaintsSection() async {
    final response = await _apiConsumer.get(EndPoints.complaintsStatsUrl);
    return ComplaintsSectionEntity.fromJson(response);
  }
}
