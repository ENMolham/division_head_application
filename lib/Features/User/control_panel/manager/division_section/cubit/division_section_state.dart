part of 'division_section_cubit.dart';

@freezed
class DivisionSectionState with _$DivisionSectionState {
  const factory DivisionSectionState.initial() = _Initial;
  const factory DivisionSectionState.loading() = _Loading;
  const factory DivisionSectionState.success(
    DivisionSectionEntity divisionSectionEntity,
  ) = _Success;
  const factory DivisionSectionState.error(
    NetworkExceptions networkExceptions,
  ) = _Error;
}
