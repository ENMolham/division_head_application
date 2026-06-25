import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Model/complaints_page_entity.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Repostry/basereposotry_complaints_page.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Web%20Service/complaints_page_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotrycomplaintsPage)
class ComplaintsPageReposotryImpl implements BaseReposotrycomplaintsPage {
  final NetworkInfo _networkInfo;
  final ComplaintsPageWebService _complaintsPageWebService;

  ComplaintsPageReposotryImpl({
    required NetworkInfo networkInfo,
    required ComplaintsPageWebService complaintsPageWebService,
  }) : _networkInfo = networkInfo,
       _complaintsPageWebService = complaintsPageWebService;

  @override
  Future<Either<NetworkExceptions, ComplaintsPageEntity>> complaintsPage(
    String? search,
    String? selectedTypeComplaint,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _complaintsPageWebService.complaintsPage(
          search,
          selectedTypeComplaint,
          selectedStatus,
          selectedDay,
          selectedMonth,
          selectedYear,
        );
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
