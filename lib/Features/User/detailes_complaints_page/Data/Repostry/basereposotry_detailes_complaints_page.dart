import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';

abstract class BaseReposotrydetailesComplaintsPage {
  Future<Either<NetworkExceptions, DetailesComplaintsPageEntity>>
  detailesComplaintsPage(String idComplaint);
}
