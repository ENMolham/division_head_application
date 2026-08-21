import 'package:json_annotation/json_annotation.dart';

part 'complaints_section_entity.g.dart';

@JsonSerializable()
class ComplaintsSectionEntity {
  final String message;
  final ComplaintsSectionData data;

  ComplaintsSectionEntity({required this.message, required this.data});

  factory ComplaintsSectionEntity.fromJson(Map<String, dynamic> json) =>
      _$ComplaintsSectionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintsSectionEntityToJson(this);
}

@JsonSerializable()
class ComplaintsSectionData {
  final String newCount;
  final String underReviewCount;
  final String autoTransferredCount;
  final String rejectedCount;
  final String processedCount;
  final String pendingCount;
  final String totalReceivedCount;
  final String totalFinishedCount;
  final String totalUnfinishedCount;
  final List<ComplaintTypeStat> complaintTypes;

  ComplaintsSectionData({
    required this.newCount,
    required this.underReviewCount,
    required this.autoTransferredCount,
    required this.rejectedCount,
    required this.processedCount,
    required this.pendingCount,
    required this.totalReceivedCount,
    required this.totalFinishedCount,
    required this.totalUnfinishedCount,
    required this.complaintTypes,
  });

  factory ComplaintsSectionData.fromJson(Map<String, dynamic> json) =>
      _$ComplaintsSectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintsSectionDataToJson(this);
}

@JsonSerializable()
class ComplaintTypeStat {
  final String typeName;
  final num percentage;
  final String count;

  ComplaintTypeStat({
    required this.typeName,
    required this.percentage,
    required this.count,
  });

  factory ComplaintTypeStat.fromJson(Map<String, dynamic> json) =>
      _$ComplaintTypeStatFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintTypeStatToJson(this);
}
