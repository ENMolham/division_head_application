import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Repostry/basereposotry_detailes_complaints_page.dart';
import 'package:division_head_application/trash/fak_detailes_complaints_page_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'detailes_complaints_page_state.dart';
part 'detailes_complaints_page_cubit.freezed.dart';

@injectable
class DetailesComplaintsPageCubit extends Cubit<DetailesComplaintsPageState> {
  DetailesComplaintsPageCubit(this._baseReposotrydetailesComplaintsPage)
    : super(const DetailesComplaintsPageState.initial());

  final BaseReposotrydetailesComplaintsPage
  _baseReposotrydetailesComplaintsPage;

  Future<void> emitdetailesComplaintsPage(String idComplaint) async {
    emit(const DetailesComplaintsPageState.loading());
    if (isClosed) return;
    final response = await _baseReposotrydetailesComplaintsPage
        .detailesComplaintsPage(idComplaint);
    response.fold((l) => emit(DetailesComplaintsPageState.error(l)), (r) {
      emit(DetailesComplaintsPageState.success(r));
    });
  }

  Future<void> fakEmitdetailesComplaintsPage(String idComplaint) async {
    emit(const DetailesComplaintsPageState.loading());
    if (isClosed) return;
    await Future.delayed(const Duration(milliseconds: 1500));
    emit(DetailesComplaintsPageState.success(fakdetailesComplaintsPageEntity));
    return;
  }
}
