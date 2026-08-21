part of 'transactions_section_cubit.dart';

@freezed
class TransactionsSectionState with _$TransactionsSectionState {
  const factory TransactionsSectionState.initial() = _Initial;
  const factory TransactionsSectionState.loading() = _Loading;
  const factory TransactionsSectionState.success(
    TransactionsSectionEntity transactionsSectionEntity,
  ) = _Success;
  const factory TransactionsSectionState.error(
    NetworkExceptions networkExceptions,
  ) = _Error;
}
