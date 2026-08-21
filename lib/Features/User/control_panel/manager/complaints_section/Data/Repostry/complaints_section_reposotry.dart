import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Model/complaints_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Repostry/basereposotry_complaints_section.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Web%20Service/complaints_section_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotrycomplaintsSection)
class ComplaintsSectionReposotryImpl implements BaseReposotrycomplaintsSection {
  final NetworkInfo _networkInfo;
  final ComplaintsSectionWebService _complaintsSectionWebService;

  ComplaintsSectionReposotryImpl({
    required NetworkInfo networkInfo,
    required ComplaintsSectionWebService complaintsSectionWebService,
  }) : _networkInfo = networkInfo,
       _complaintsSectionWebService = complaintsSectionWebService;

  @override
  Future<Either<NetworkExceptions, ComplaintsSectionEntity>>
  complaintsSection() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _complaintsSectionWebService.complaintsSection();
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
