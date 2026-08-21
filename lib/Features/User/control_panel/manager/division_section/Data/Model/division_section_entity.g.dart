// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'division_section_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DivisionSectionEntity _$DivisionSectionEntityFromJson(
  Map<String, dynamic> json,
) => DivisionSectionEntity(
  message: json['message'] as String,
  data: DivisionSectionData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DivisionSectionEntityToJson(
  DivisionSectionEntity instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};

DivisionSectionData _$DivisionSectionDataFromJson(Map<String, dynamic> json) =>
    DivisionSectionData(
      employeesPerformance: (json['employeesPerformance'] as List<dynamic>)
          .map((e) => EmployeePerformance.fromJson(e as Map<String, dynamic>))
          .toList(),
      weeklyPerformance: (json['weeklyPerformance'] as List<dynamic>)
          .map((e) => PerformancePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      monthlyPerformance: (json['monthlyPerformance'] as List<dynamic>)
          .map((e) => PerformancePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DivisionSectionDataToJson(
  DivisionSectionData instance,
) => <String, dynamic>{
  'employeesPerformance': instance.employeesPerformance,
  'weeklyPerformance': instance.weeklyPerformance,
  'monthlyPerformance': instance.monthlyPerformance,
};

EmployeePerformance _$EmployeePerformanceFromJson(Map<String, dynamic> json) =>
    EmployeePerformance(
      employeeID: json['employeeID'] as String,
      employeeName: json['employeeName'] as String,
      employeeImageUrl: json['employeeImageUrl'] as String,
      completionPercentage: json['completionPercentage'] as num,
      completedTransactionsCount: json['completedTransactionsCount'] as String,
    );

Map<String, dynamic> _$EmployeePerformanceToJson(
  EmployeePerformance instance,
) => <String, dynamic>{
  'employeeID': instance.employeeID,
  'employeeName': instance.employeeName,
  'employeeImageUrl': instance.employeeImageUrl,
  'completionPercentage': instance.completionPercentage,
  'completedTransactionsCount': instance.completedTransactionsCount,
};

PerformancePoint _$PerformancePointFromJson(Map<String, dynamic> json) =>
    PerformancePoint(
      label: json['label'] as String,
      value: json['value'] as num,
    );

Map<String, dynamic> _$PerformancePointToJson(PerformancePoint instance) =>
    <String, dynamic>{'label': instance.label, 'value': instance.value};
