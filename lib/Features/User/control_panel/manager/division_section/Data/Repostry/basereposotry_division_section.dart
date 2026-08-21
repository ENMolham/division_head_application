import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Model/division_section_entity.dart';

abstract class BaseReposotrydivisionSection {
  Future<Either<NetworkExceptions, DivisionSectionEntity>> divisionSection();
}
