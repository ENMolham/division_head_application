import 'package:freezed_annotation/freezed_annotation.dart';

part 'division_section_entity.g.dart';

@JsonSerializable()
class DivisionSectionEntity {
  final String message;
  final DivisionSectionData data;

  DivisionSectionEntity({required this.message, required this.data});

  factory DivisionSectionEntity.fromJson(Map<String, dynamic> json) =>
      _$DivisionSectionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DivisionSectionEntityToJson(this);
}

@JsonSerializable()
class DivisionSectionData {
  final List<EmployeePerformance> employeesPerformance;
  final List<PerformancePoint> weeklyPerformance;
  final List<PerformancePoint> monthlyPerformance;

  DivisionSectionData({
    required this.employeesPerformance,
    required this.weeklyPerformance,
    required this.monthlyPerformance,
  });

  factory DivisionSectionData.fromJson(Map<String, dynamic> json) =>
      _$DivisionSectionDataFromJson(json);

  Map<String, dynamic> toJson() => _$DivisionSectionDataToJson(this);
}

@JsonSerializable()
class EmployeePerformance {
  final String employeeID;
  final String employeeName;
  final String employeeImageUrl;
  final num completionPercentage;
  final String completedTransactionsCount;

  EmployeePerformance({
    required this.employeeID,
    required this.employeeName,
    required this.employeeImageUrl,
    required this.completionPercentage,
    required this.completedTransactionsCount,
  });

  factory EmployeePerformance.fromJson(Map<String, dynamic> json) =>
      _$EmployeePerformanceFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeePerformanceToJson(this);
}

@JsonSerializable()
class PerformancePoint {
  final String label;
  final num value;

  PerformancePoint({required this.label, required this.value});

  factory PerformancePoint.fromJson(Map<String, dynamic> json) =>
      _$PerformancePointFromJson(json);

  Map<String, dynamic> toJson() => _$PerformancePointToJson(this);
}
