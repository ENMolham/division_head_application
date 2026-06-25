import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_detailes_page_entity.g.dart';

@JsonSerializable()
class EmployeeDetailesPageEntity {
  final String message;
  final String employeeID;
  final String employeeUrlImage;
  final String employeeFirstName;
  final String employeeLasttName;
  final String employeeFathertName;
  final String employeeMotherName;
  final String employeeBirthDate;
  final String employeeBirthPlace;
  final String employeeNationalID;
  final String employeePhone;
  final String employeeTelePhone;
  final String employeeEmail;
  final String employeeAdress;
  final String employeeEmploymentDate;
  final String employeeAppointmentDate;
  final String employeeEmploymentNumber;
  final String employeeRole;
  final String employeeStatus;
  final int totalTransaction;
  final int suspendedTransaction;
  final int inProcessTransaction;
  final int rejectedTransaction;
  final int convertedTransaction;
  final int exceptionallyConvertedTransaction;
  final List<Transactions> transactions;

  EmployeeDetailesPageEntity({
    required this.message,
    required this.transactions,
    required this.employeeID,
    required this.employeeUrlImage,
    required this.employeeFirstName,
    required this.employeeLasttName,
    required this.employeeFathertName,
    required this.employeeMotherName,
    required this.employeeBirthDate,
    required this.employeeBirthPlace,
    required this.employeeNationalID,
    required this.employeePhone,
    required this.employeeTelePhone,
    required this.employeeEmail,
    required this.employeeAdress,
    required this.employeeEmploymentDate,
    required this.employeeAppointmentDate,
    required this.employeeEmploymentNumber,
    required this.employeeRole,
    required this.employeeStatus,
    required this.totalTransaction,
    required this.suspendedTransaction,
    required this.inProcessTransaction,
    required this.rejectedTransaction,
    required this.convertedTransaction,
    required this.exceptionallyConvertedTransaction,
  });

  factory EmployeeDetailesPageEntity.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDetailesPageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeDetailesPageEntityToJson(this);
}

@JsonSerializable()
class Transactions {
  final String transactionID;
  final String transactionName;
  final String nameUserSubmaitTransaction;
  final String nationalId;
  final String dateSubmaitTransaction;
  final String dateReceiveTransaction;
  final String? dateEndTransaction;
  final String statusTransaction;

  Transactions({
    required this.transactionID,
    required this.transactionName,
    required this.nameUserSubmaitTransaction,
    required this.nationalId,
    required this.dateSubmaitTransaction,
    required this.dateReceiveTransaction,
    this.dateEndTransaction,
    required this.statusTransaction,
  });

  factory Transactions.fromJson(Map<String, dynamic> json) =>
      _$TransactionsFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionsToJson(this);
}
