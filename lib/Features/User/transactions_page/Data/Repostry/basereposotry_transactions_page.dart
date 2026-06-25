import 'package:dartz/dartz.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/transactions_page/Data/Model/transactions_page_entity.dart';

abstract class BaseReposotrytransactionsPage {
  Future<Either<NetworkExceptions, TransactionsPageEntity>> transactionsPage(
    String? search,
    String? selectedWhoTransaction,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
    bool isArchived,
  );
}
