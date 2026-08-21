// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaints_section_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComplaintsSectionEntity _$ComplaintsSectionEntityFromJson(
  Map<String, dynamic> json,
) => ComplaintsSectionEntity(
  message: json['message'] as String,
  data: ComplaintsSectionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ComplaintsSectionEntityToJson(
  ComplaintsSectionEntity instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};

ComplaintsSectionData _$ComplaintsSectionDataFromJson(
  Map<String, dynamic> json,
) => ComplaintsSectionData(
  newCount: json['newCount'] as String,
  underReviewCount: json['underReviewCount'] as String,
  autoTransferredCount: json['autoTransferredCount'] as String,
  rejectedCount: json['rejectedCount'] as String,
  processedCount: json['processedCount'] as String,
  pendingCount: json['pendingCount'] as String,
  totalReceivedCount: json['totalReceivedCount'] as String,
  totalFinishedCount: json['totalFinishedCount'] as String,
  totalUnfinishedCount: json['totalUnfinishedCount'] as String,
  complaintTypes: (json['complaintTypes'] as List<dynamic>)
      .map((e) => ComplaintTypeStat.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ComplaintsSectionDataToJson(
  ComplaintsSectionData instance,
) => <String, dynamic>{
  'newCount': instance.newCount,
  'underReviewCount': instance.underReviewCount,
  'autoTransferredCount': instance.autoTransferredCount,
  'rejectedCount': instance.rejectedCount,
  'processedCount': instance.processedCount,
  'pendingCount': instance.pendingCount,
  'totalReceivedCount': instance.totalReceivedCount,
  'totalFinishedCount': instance.totalFinishedCount,
  'totalUnfinishedCount': instance.totalUnfinishedCount,
  'complaintTypes': instance.complaintTypes,
};

ComplaintTypeStat _$ComplaintTypeStatFromJson(Map<String, dynamic> json) =>
    ComplaintTypeStat(
      typeName: json['typeName'] as String,
      percentage: json['percentage'] as num,
      count: json['count'] as String,
    );

Map<String, dynamic> _$ComplaintTypeStatToJson(ComplaintTypeStat instance) =>
    <String, dynamic>{
      'typeName': instance.typeName,
      'percentage': instance.percentage,
      'count': instance.count,
    };
