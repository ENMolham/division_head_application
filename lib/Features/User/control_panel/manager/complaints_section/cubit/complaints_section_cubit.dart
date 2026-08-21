import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Model/complaints_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/Data/Repostry/basereposotry_complaints_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'complaints_section_state.dart';
part 'complaints_section_cubit.freezed.dart';

@injectable
class ComplaintsSectionCubit extends Cubit<ComplaintsSectionState> {
  ComplaintsSectionCubit(this._baseReposotrycomplaintsSection)
    : super(const ComplaintsSectionState.initial());

  final BaseReposotrycomplaintsSection _baseReposotrycomplaintsSection;

  Future<void> emitcomplaintsSection() async {
    emit(const ComplaintsSectionState.loading());
    final response = await _baseReposotrycomplaintsSection.complaintsSection();
    if (isClosed) return;
    response.fold((l) => emit(ComplaintsSectionState.error(l)), (r) {
      emit(ComplaintsSectionState.success(r));
    });
  }
}
