import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Model/transactions_section_entity.dart';

abstract class BaseReposotrytransactionsSection {
  Future<Either<NetworkExceptions, TransactionsSectionEntity>>
  transactionsSection();
}
