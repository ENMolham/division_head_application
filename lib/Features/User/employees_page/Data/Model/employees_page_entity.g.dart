// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employees_page_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeesPageEntity _$EmployeesPageEntityFromJson(Map<String, dynamic> json) =>
    EmployeesPageEntity(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => Data.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EmployeesPageEntityToJson(
  EmployeesPageEntity instance,
) => <String, dynamic>{'message': instance.message, 'data': instance.data};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  employeeID: json['employeeID'] as String,
  employeeUrlImage: json['employeeUrlImage'] as String,
  employeePhone: json['employeePhone'] as String,
  employeeAdress: json['employeeAdress'] as String,
  employeeEmploymentDate: json['employeeEmploymentDate'] as String,
  employeeAppointmentDate: json['employeeAppointmentDate'] as String,
  employeeStatus: json['employeeStatus'] as String,
  employeeName: json['employeeName'] as String,
  employeeNationalID: json['employeeNationalID'] as String,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'employeeID': instance.employeeID,
  'employeeUrlImage': instance.employeeUrlImage,
  'employeeName': instance.employeeName,
  'employeeNationalID': instance.employeeNationalID,
  'employeePhone': instance.employeePhone,
  'employeeAdress': instance.employeeAdress,
  'employeeEmploymentDate': instance.employeeEmploymentDate,
  'employeeAppointmentDate': instance.employeeAppointmentDate,
  'employeeStatus': instance.employeeStatus,
};
