import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/transactions_page/Data/Model/transactions_page_entity.dart';
import 'package:division_head_application/Features/User/transactions_page/Data/Repostry/basereposotry_transactions_page.dart';
import 'package:division_head_application/trash/fak_transactions_page_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'transactions_page_state.dart';
part 'transactions_page_cubit.freezed.dart';

@injectable
class TransactionsPageCubit extends Cubit<TransactionsPageState> {
  TransactionsPageCubit(this._baseReposotrytransactionsPage)
    : super(const TransactionsPageState.initial());

  final BaseReposotrytransactionsPage _baseReposotrytransactionsPage;

  Future<void> emittransactionsPage(
    String? search,
    String? selectedWhoTransaction,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
    bool isArchived,
  ) async {
    emit(const TransactionsPageState.loading());
    if (isClosed) return;
    final response = await _baseReposotrytransactionsPage.transactionsPage(
      search,
      selectedWhoTransaction,
      selectedStatus,
      selectedDay,
      selectedMonth,
      selectedYear,
      isArchived,
    );
    response.fold((l) => emit(TransactionsPageState.error(l)), (r) {
      emit(TransactionsPageState.success(r));
    });
  }

  Future<void> fakEmittransactionsPage(
    String? search,
    String? selectedWhoTransaction,
    String? selectedStatus,
    String? selectedDay,
    String? selectedMonth,
    String? selectedYear,
    bool isArchived,
  ) async {
    emit(const TransactionsPageState.loading());
    if (isClosed) return;
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(TransactionsPageState.success(faktransactionsPageEntity));
    return;
  }
}
