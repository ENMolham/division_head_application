import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Model/complaints_page_entity.dart';
import 'package:injectable/injectable.dart';

abstract class ComplaintsPageWebService {
  Future<ComplaintsPageEntity> complaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  );
}

@Singleton(as: ComplaintsPageWebService)
class ComplaintsPageWebServiceImpl implements ComplaintsPageWebService {
  final ApiConsumer _apiConsumer;

  ComplaintsPageWebServiceImpl(this._apiConsumer);

  @override
  Future<ComplaintsPageEntity> complaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  ) async {
    final body = {
      if (search?.isNotEmpty ?? false) 'search': search,
      if (selectedTypeComplaint?.isNotEmpty ?? false)
        'selectedTypeComplaint': selectedTypeComplaint,
      if (selectedStatus?.isNotEmpty ?? false) 'selectedStatus': selectedStatus,
      if (selectedDay?.isNotEmpty ?? false) 'selectedDay': selectedDay,
      if (selectedMonth?.isNotEmpty ?? false) 'selectedMonth': selectedMonth,
      if (selectedYear?.isNotEmpty ?? false) 'selectedYear': selectedYear,
    };
    final response = await _apiConsumer.post(
      EndPoints.complaintsPageUrl,
      body: body,
    );
    return ComplaintsPageEntity.fromJson(response);
  }
}
