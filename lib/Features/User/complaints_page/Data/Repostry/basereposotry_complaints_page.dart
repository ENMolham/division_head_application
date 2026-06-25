import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Model/complaints_page_entity.dart';

abstract class BaseReposotrycomplaintsPage {
  Future<Either<NetworkExceptions, ComplaintsPageEntity>> complaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  );
}
