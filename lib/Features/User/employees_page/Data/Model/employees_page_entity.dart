import 'package:freezed_annotation/freezed_annotation.dart';

part 'employees_page_entity.g.dart';

@JsonSerializable()
class EmployeesPageEntity {
  final String message;
  final List<Data> data;

  EmployeesPageEntity({required this.message, required this.data});

  factory EmployeesPageEntity.fromJson(Map<String, dynamic> json) =>
      _$EmployeesPageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeesPageEntityToJson(this);
}

@JsonSerializable()
class Data {
  final String employeeID;
  final String employeeUrlImage;
  final String employeeName;
  final String employeeNationalID;
  final String employeePhone;
  final String employeeAdress;
  final String employeeEmploymentDate;
  final String employeeAppointmentDate;
  final String employeeStatus;

  Data({
    required this.employeeID,
    required this.employeeUrlImage,
    required this.employeePhone,
    required this.employeeAdress,
    required this.employeeEmploymentDate,
    required this.employeeAppointmentDate,
    required this.employeeStatus,
    required this.employeeName,
    required this.employeeNationalID,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
