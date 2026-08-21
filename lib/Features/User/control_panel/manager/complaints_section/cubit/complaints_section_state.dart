part of 'complaints_section_cubit.dart';

@freezed
class ComplaintsSectionState with _$ComplaintsSectionState {
  const factory ComplaintsSectionState.initial() = _Initial;
  const factory ComplaintsSectionState.loading() = _Loading;
  const factory ComplaintsSectionState.success(
    ComplaintsSectionEntity complaintsSectionEntity,
  ) = _Success;
  const factory ComplaintsSectionState.error(
    NetworkExceptions networkExceptions,
  ) = _Error;
}
