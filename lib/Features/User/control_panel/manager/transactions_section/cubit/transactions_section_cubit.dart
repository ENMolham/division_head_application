import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Model/transactions_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/Data/Repostry/basereposotry_transactions_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'transactions_section_state.dart';
part 'transactions_section_cubit.freezed.dart';

@injectable
class TransactionsSectionCubit extends Cubit<TransactionsSectionState> {
  TransactionsSectionCubit(this._baseReposotrytransactionsSection)
    : super(const TransactionsSectionState.initial());

  final BaseReposotrytransactionsSection _baseReposotrytransactionsSection;

  Future<void> emittransactionsSection() async {
    emit(const TransactionsSectionState.loading());
    final response = await _baseReposotrytransactionsSection
        .transactionsSection();
    if (isClosed) return;
    response.fold((l) => emit(TransactionsSectionState.error(l)), (r) {
      emit(TransactionsSectionState.success(r));
    });
  }
}
