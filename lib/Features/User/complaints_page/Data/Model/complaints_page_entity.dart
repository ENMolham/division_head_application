import 'package:freezed_annotation/freezed_annotation.dart';

part 'complaints_page_entity.g.dart';

@JsonSerializable()
class ComplaintsPageEntity {
  final String message;
  final List<Data> data;

  ComplaintsPageEntity({required this.message, required this.data});

  factory ComplaintsPageEntity.fromJson(Map<String, dynamic> json) =>
      _$ComplaintsPageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintsPageEntityToJson(this);
}

@JsonSerializable()
class Data {
  final String complaintID;
  final String complaintType;
  final String nameUserSubmitedComplaint;
  final String userNationalID;
  final String complaintSubmitedDateAndTime;
  final String complaintReciveDateAndTime;
  final String? complaintEndDateAndTime;
  final String complaintStatus;

  Data({
    required this.complaintID,
    required this.complaintType,
    required this.nameUserSubmitedComplaint,
    required this.userNationalID,
    required this.complaintSubmitedDateAndTime,
    this.complaintEndDateAndTime,
    required this.complaintStatus,
    required this.complaintReciveDateAndTime,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
