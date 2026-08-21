import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Model/division_section_entity.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/Data/Repostry/basereposotry_division_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'division_section_state.dart';
part 'division_section_cubit.freezed.dart';

@injectable
class DivisionSectionCubit extends Cubit<DivisionSectionState> {
  DivisionSectionCubit(this._baseReposotrydivisionSection)
    : super(const DivisionSectionState.initial());

  final BaseReposotrydivisionSection _baseReposotrydivisionSection;

  Future<void> emitdivisionSection() async {
    emit(const DivisionSectionState.loading());
    final response = await _baseReposotrydivisionSection.divisionSection();
    if (isClosed) return;
    response.fold((l) => emit(DivisionSectionState.error(l)), (r) {
      emit(DivisionSectionState.success(r));
    });
  }
}
