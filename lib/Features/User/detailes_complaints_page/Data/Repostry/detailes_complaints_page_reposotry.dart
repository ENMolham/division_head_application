import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Repostry/basereposotry_detailes_complaints_page.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Web%20Service/detailes_complaints_page_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotrydetailesComplaintsPage)
class DetailesComplaintsPageReposotryImpl
    implements BaseReposotrydetailesComplaintsPage {
  final NetworkInfo _networkInfo;
  final DetailesComplaintsPageWebService _detailesComplaintsPageWebService;

  DetailesComplaintsPageReposotryImpl({
    required NetworkInfo networkInfo,
    required DetailesComplaintsPageWebService detailesComplaintsPageWebService,
  }) : _networkInfo = networkInfo,
       _detailesComplaintsPageWebService = detailesComplaintsPageWebService;

  @override
  Future<Either<NetworkExceptions, DetailesComplaintsPageEntity>>
  detailesComplaintsPage(String idComplaint) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _detailesComplaintsPageWebService
            .detailesComplaintsPage(idComplaint);
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
