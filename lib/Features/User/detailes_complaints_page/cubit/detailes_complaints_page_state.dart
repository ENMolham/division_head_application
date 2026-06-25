part of 'detailes_complaints_page_cubit.dart';

@freezed
class DetailesComplaintsPageState with _$DetailesComplaintsPageState {
  const factory DetailesComplaintsPageState.initial() = _Initial;
  const factory DetailesComplaintsPageState.loading() = _Loading;
  const factory DetailesComplaintsPageState.success(
    DetailesComplaintsPageEntity detailesComplaintsPageEntity,
  ) = _Success;
  const factory DetailesComplaintsPageState.error(
    NetworkExceptions networkExceptions,
  ) = _Error;
}
