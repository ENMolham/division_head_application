part of 'complaints_page_cubit.dart';

@freezed
class ComplaintsPageState with _$ComplaintsPageState {
  const factory ComplaintsPageState.initial() = _Initial;
  const factory ComplaintsPageState.loading() = _Loading;
  const factory ComplaintsPageState.success(
    ComplaintsPageEntity complaintsPageEntity,
  ) = _Success;
  const factory ComplaintsPageState.error(NetworkExceptions networkExceptions) =
      _Error;
}
