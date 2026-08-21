import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Model/complaints_section_entity.dart';

abstract class BaseReposotrycomplaintsSection {
  Future<Either<NetworkExceptions, ComplaintsSectionEntity>>
  complaintsSection();
}
