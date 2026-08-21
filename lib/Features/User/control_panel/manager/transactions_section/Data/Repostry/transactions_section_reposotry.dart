import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/Network/network_info.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Model/transactions_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Repostry/basereposotry_transactions_section.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Web%20Service/transactions_section_webservice.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: BaseReposotrytransactionsSection)
class TransactionsSectionReposotryImpl
    implements BaseReposotrytransactionsSection {
  final NetworkInfo _networkInfo;
  final TransactionsSectionWebService _transactionsSectionWebService;

  TransactionsSectionReposotryImpl({
    required NetworkInfo networkInfo,
    required TransactionsSectionWebService transactionsSectionWebService,
  }) : _networkInfo = networkInfo,
       _transactionsSectionWebService = transactionsSectionWebService;

  @override
  Future<Either<NetworkExceptions, TransactionsSectionEntity>>
  transactionsSection() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _transactionsSectionWebService
            .transactionsSection();
        return Right(response);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
