import 'package:division_head_application/Core/api/api_consumer.dart';
import 'package:division_head_application/Core/api/end_points.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Model/transactions_section_entity.dart';
import 'package:injectable/injectable.dart';

abstract class TransactionsSectionWebService {
  Future<TransactionsSectionEntity> transactionsSection();
}

@Singleton(as: TransactionsSectionWebService)
class TransactionsSectionWebServiceImpl
    implements TransactionsSectionWebService {
  final ApiConsumer _apiConsumer;

  TransactionsSectionWebServiceImpl(this._apiConsumer);

  @override
  Future<TransactionsSectionEntity> transactionsSection() async {
    final response = await _apiConsumer.get(EndPoints.transactionsStatsUrl);
    return TransactionsSectionEntity.fromJson(response);
  }
}
