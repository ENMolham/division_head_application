import 'package:freezed_annotation/freezed_annotation.dart';

part 'transactions_section_entity.g.dart';

@JsonSerializable()
class TransactionsSectionEntity {
  final String message;
  final TransactionsSectionData data;

  TransactionsSectionEntity({required this.message, required this.data});

  factory TransactionsSectionEntity.fromJson(Map<String, dynamic> json) =>
      _$TransactionsSectionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionsSectionEntityToJson(this);
}

@JsonSerializable()
class TransactionsSectionData {
  final String newCount;
  final String underReviewCount;
  final String transferredCount;
  final String exceptionalTransferredCount;
  final String rejectedCount;
  final String pendingCount;
  final String totalReceivedCount;
  final String totalFinishedCount;

  TransactionsSectionData({
    required this.newCount,
    required this.underReviewCount,
    required this.transferredCount,
    required this.exceptionalTransferredCount,
    required this.rejectedCount,
    required this.pendingCount,
    required this.totalReceivedCount,
    required this.totalFinishedCount,
  });

  factory TransactionsSectionData.fromJson(Map<String, dynamic> json) =>
      _$TransactionsSectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionsSectionDataToJson(this);
}
