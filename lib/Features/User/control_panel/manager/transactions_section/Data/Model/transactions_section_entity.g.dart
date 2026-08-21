// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_section_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionsSectionEntity _$TransactionsSectionEntityFromJson(
  Map<String, dynamic> json,
) => TransactionsSectionEntity(
  message: json['message'] as String,
  data: TransactionsSectionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TransactionsSectionEntityToJson(
  TransactionsSectionEntity instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};

TransactionsSectionData _$TransactionsSectionDataFromJson(
  Map<String, dynamic> json,
) => TransactionsSectionData(
  newCount: json['newCount'] as String,
  underReviewCount: json['underReviewCount'] as String,
  transferredCount: json['transferredCount'] as String,
  exceptionalTransferredCount: json['exceptionalTransferredCount'] as String,
  rejectedCount: json['rejectedCount'] as String,
  pendingCount: json['pendingCount'] as String,
  totalReceivedCount: json['totalReceivedCount'] as String,
  totalFinishedCount: json['totalFinishedCount'] as String,
);

Map<String, dynamic> _$TransactionsSectionDataToJson(
  TransactionsSectionData instance,
) => <String, dynamic>{
  'newCount': instance.newCount,
  'underReviewCount': instance.underReviewCount,
  'transferredCount': instance.transferredCount,
  'exceptionalTransferredCount': instance.exceptionalTransferredCount,
  'rejectedCount': instance.rejectedCount,
  'pendingCount': instance.pendingCount,
  'totalReceivedCount': instance.totalReceivedCount,
  'totalFinishedCount': instance.totalFinishedCount,
};
