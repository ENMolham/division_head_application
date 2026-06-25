// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detailes_complaints_page_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailesComplaintsPageEntity _$DetailesComplaintsPageEntityFromJson(
  Map<String, dynamic> json,
) => DetailesComplaintsPageEntity(
  message: json['message'] as String,
  transactionName: json['transactionName'] as String?,
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => Attachments.fromJson(e as Map<String, dynamic>))
      .toList(),
  timeline: (json['timeline'] as List<dynamic>)
      .map((e) => Timeline.fromJson(e as Map<String, dynamic>))
      .toList(),
  replies: (json['replies'] as List<dynamic>)
      .map((e) => Replies.fromJson(e as Map<String, dynamic>))
      .toList(),
  complaintID: json['complaintID'] as String,
  complaintType: json['complaintType'] as String,
  complaintSubmitedDateAndTime: json['complaintSubmitedDateAndTime'] as String,
  complaintEndDateAndTime: json['complaintEndDateAndTime'] as String?,
  complaintStatus: json['complaintStatus'] as String,
  nameUserSubmitedComplaint: json['nameUserSubmitedComplaint'] as String,
  userNationalID: json['userNationalID'] as String,
  complaintTitle: json['complaintTitle'] as String,
  complaintDescription: json['complaintDescription'] as String,
  employeeName: json['employeeName'] as String?,
  transactionId: json['transactionId'] as String?,
  transactionDateSubmitted: json['transactionDateSubmitted'] as String?,
  transactionNowStatus: json['transactionNowStatus'] as String?,
  complaintPreviousId: json['complaintPreviousId'] as String?,
  complaintPreviousTitle: json['complaintPreviousTitle'] as String?,
  complaintPreviousDateSubmitted:
      json['complaintPreviousDateSubmitted'] as String?,
  complaintPreviousNowStatus: json['complaintPreviousNowStatus'] as String?,
);

Map<String, dynamic> _$DetailesComplaintsPageEntityToJson(
  DetailesComplaintsPageEntity instance,
) => <String, dynamic>{
  'message': instance.message,
  'complaintID': instance.complaintID,
  'complaintType': instance.complaintType,
  'complaintSubmitedDateAndTime': instance.complaintSubmitedDateAndTime,
  'complaintEndDateAndTime': instance.complaintEndDateAndTime,
  'complaintStatus': instance.complaintStatus,
  'nameUserSubmitedComplaint': instance.nameUserSubmitedComplaint,
  'userNationalID': instance.userNationalID,
  'complaintTitle': instance.complaintTitle,
  'complaintDescription': instance.complaintDescription,
  'employeeName': instance.employeeName,
  'transactionId': instance.transactionId,
  'transactionName': instance.transactionName,
  'transactionDateSubmitted': instance.transactionDateSubmitted,
  'transactionNowStatus': instance.transactionNowStatus,
  'complaintPreviousId': instance.complaintPreviousId,
  'complaintPreviousTitle': instance.complaintPreviousTitle,
  'complaintPreviousDateSubmitted': instance.complaintPreviousDateSubmitted,
  'complaintPreviousNowStatus': instance.complaintPreviousNowStatus,
  'attachments': instance.attachments,
  'timeline': instance.timeline,
  'replies': instance.replies,
};

Attachments _$AttachmentsFromJson(Map<String, dynamic> json) => Attachments(
  attachmentType: json['attachmentType'] as String,
  attachmentName: json['attachmentName'] as String,
  attachmentUploadDate: json['attachmentUploadDate'] as String,
  attachmentPath: json['attachmentPath'] as String,
  whoUploaded: json['whoUploaded'] as String,
);

Map<String, dynamic> _$AttachmentsToJson(Attachments instance) =>
    <String, dynamic>{
      'attachmentType': instance.attachmentType,
      'attachmentName': instance.attachmentName,
      'attachmentUploadDate': instance.attachmentUploadDate,
      'attachmentPath': instance.attachmentPath,
      'whoUploaded': instance.whoUploaded,
    };

Timeline _$TimelineFromJson(Map<String, dynamic> json) => Timeline(
  action: json['action'] as String,
  descreption: json['descreption'] as String,
  date: json['date'] as String,
);

Map<String, dynamic> _$TimelineToJson(Timeline instance) => <String, dynamic>{
  'action': instance.action,
  'descreption': instance.descreption,
  'date': instance.date,
};

Replies _$RepliesFromJson(Map<String, dynamic> json) => Replies(
  type: json['type'] as String,
  name: json['name'] as String,
  date: json['date'] as String,
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => Attachments.fromJson(e as Map<String, dynamic>))
      .toList(),
  text: json['text'] as String?,
);

Map<String, dynamic> _$RepliesToJson(Replies instance) => <String, dynamic>{
  'type': instance.type,
  'name': instance.name,
  'date': instance.date,
  'text': instance.text,
  'attachments': instance.attachments,
};
