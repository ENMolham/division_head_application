import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';
import 'package:injectable/injectable.dart';

abstract class DetailesComplaintsPageWebService {
  Future<DetailesComplaintsPageEntity> detailesComplaintsPage(
    String idComplaint,
  );
}

@Singleton(as: DetailesComplaintsPageWebService)
class DetailesComplaintsPageWebServiceImpl
    implements DetailesComplaintsPageWebService {
  final ApiConsumer _apiConsumer;

  DetailesComplaintsPageWebServiceImpl(this._apiConsumer);

  @override
  Future<DetailesComplaintsPageEntity> detailesComplaintsPage(
    String idComplaint,
  ) async {
    final response = await _apiConsumer.post(
      EndPoints.detailesComplaintsPageUrl,
      body: {'idComplaint': idComplaint},
    );
    return DetailesComplaintsPageEntity.fromJson(response);
  }
}
