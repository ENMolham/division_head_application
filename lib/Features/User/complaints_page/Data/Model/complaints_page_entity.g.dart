// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaints_page_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComplaintsPageEntity _$ComplaintsPageEntityFromJson(
  Map<String, dynamic> json,
) => ComplaintsPageEntity(
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>)
      .map((e) => Data.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ComplaintsPageEntityToJson(
  ComplaintsPageEntity instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  complaintID: json['complaintID'] as String,
  complaintType: json['complaintType'] as String,
  nameUserSubmitedComplaint: json['nameUserSubmitedComplaint'] as String,
  userNationalID: json['userNationalID'] as String,
  complaintSubmitedDateAndTime: json['complaintSubmitedDateAndTime'] as String,
  complaintEndDateAndTime: json['complaintEndDateAndTime'] as String?,
  complaintStatus: json['complaintStatus'] as String,
  complaintReciveDateAndTime: json['complaintReciveDateAndTime'] as String,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'complaintID': instance.complaintID,
  'complaintType': instance.complaintType,
  'nameUserSubmitedComplaint': instance.nameUserSubmitedComplaint,
  'userNationalID': instance.userNationalID,
  'complaintSubmitedDateAndTime': instance.complaintSubmitedDateAndTime,
  'complaintReciveDateAndTime': instance.complaintReciveDateAndTime,
  'complaintEndDateAndTime': instance.complaintEndDateAndTime,
  'complaintStatus': instance.complaintStatus,
};
