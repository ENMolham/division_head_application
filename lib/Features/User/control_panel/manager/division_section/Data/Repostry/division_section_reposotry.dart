import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Model/division_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Repostry/basereposotry_division_section.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Web%20Service/division_section_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotrydivisionSection)
class DivisionSectionReposotryImpl implements BaseReposotrydivisionSection {
  final NetworkInfo _networkInfo;
  final DivisionSectionWebService _divisionSectionWebService;

  DivisionSectionReposotryImpl({
    required NetworkInfo networkInfo,
    required DivisionSectionWebService divisionSectionWebService,
  }) : _networkInfo = networkInfo,
       _divisionSectionWebService = divisionSectionWebService;

  @override
  Future<Either<NetworkExceptions, DivisionSectionEntity>>
  divisionSection() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _divisionSectionWebService.divisionSection();
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
