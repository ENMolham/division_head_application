import 'package:freezed_annotation/freezed_annotation.dart';

part 'detailes_complaints_page_entity.g.dart';

@JsonSerializable()
class DetailesComplaintsPageEntity {
  final String message;
  final String complaintID;
  final String complaintType;
  final String complaintSubmitedDateAndTime;
  final String? complaintEndDateAndTime;
  final String complaintStatus;
  final String nameUserSubmitedComplaint;
  final String userNationalID;

  final String complaintTitle;
  final String complaintDescription;

  final String? employeeName;

  final String? transactionId;
  final String? transactionName;
  final String? transactionDateSubmitted;
  final String? transactionNowStatus;

  final String? complaintPreviousId;
  final String? complaintPreviousTitle;
  final String? complaintPreviousDateSubmitted;
  final String? complaintPreviousNowStatus;

  final List<Attachments>? attachments;
  final List<Timeline> timeline;
  final List<Replies> replies;

  DetailesComplaintsPageEntity({
    required this.message,
    required this.transactionName,
    this.attachments,
    required this.timeline,
    required this.replies,
    required this.complaintID,
    required this.complaintType,
    required this.complaintSubmitedDateAndTime,
    this.complaintEndDateAndTime,
    required this.complaintStatus,
    required this.nameUserSubmitedComplaint,
    required this.userNationalID,
    required this.complaintTitle,
    required this.complaintDescription,
    this.employeeName,
    this.transactionId,
    this.transactionDateSubmitted,
    this.transactionNowStatus,
    this.complaintPreviousId,
    this.complaintPreviousTitle,
    this.complaintPreviousDateSubmitted,
    this.complaintPreviousNowStatus,
  });

  factory DetailesComplaintsPageEntity.fromJson(Map<String, dynamic> json) =>
      _$DetailesComplaintsPageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DetailesComplaintsPageEntityToJson(this);
}

@JsonSerializable()
class Attachments {
  final String attachmentType;
  final String attachmentName;
  final String attachmentUploadDate;
  final String attachmentPath;
  final String whoUploaded;

  Attachments({
    required this.attachmentType,
    required this.attachmentName,
    required this.attachmentUploadDate,
    required this.attachmentPath,
    required this.whoUploaded,
  });

  factory Attachments.fromJson(Map<String, dynamic> json) =>
      _$AttachmentsFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentsToJson(this);
}

@JsonSerializable()
class Timeline {
  final String action;
  final String descreption;
  final String date;

  Timeline({
    required this.action,
    required this.descreption,
    required this.date,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) =>
      _$TimelineFromJson(json);

  Map<String, dynamic> toJson() => _$TimelineToJson(this);
}

@JsonSerializable()
class Replies {
  final String type;
  final String name;
  final String date;
  final String? text;
  final List<Attachments>? attachments;

  Replies({
    required this.type,
    required this.name,
    required this.date,
    this.attachments,
    this.text,
  });

  factory Replies.fromJson(Map<String, dynamic> json) =>
      _$RepliesFromJson(json);

  Map<String, dynamic> toJson() => _$RepliesToJson(this);
}
