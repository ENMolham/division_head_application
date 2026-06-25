// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_detailes_page_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeDetailesPageEntity _$EmployeeDetailesPageEntityFromJson(
  Map<String, dynamic> json,
) => EmployeeDetailesPageEntity(
  message: json['message'] as String,
  transactions: (json['transactions'] as List<dynamic>)
      .map((e) => Transactions.fromJson(e as Map<String, dynamic>))
      .toList(),
  employeeID: json['employeeID'] as String,
  employeeUrlImage: json['employeeUrlImage'] as String,
  employeeFirstName: json['employeeFirstName'] as String,
  employeeLasttName: json['employeeLasttName'] as String,
  employeeFathertName: json['employeeFathertName'] as String,
  employeeMotherName: json['employeeMotherName'] as String,
  employeeBirthDate: json['employeeBirthDate'] as String,
  employeeBirthPlace: json['employeeBirthPlace'] as String,
  employeeNationalID: json['employeeNationalID'] as String,
  employeePhone: json['employeePhone'] as String,
  employeeTelePhone: json['employeeTelePhone'] as String,
  employeeEmail: json['employeeEmail'] as String,
  employeeAdress: json['employeeAdress'] as String,
  employeeEmploymentDate: json['employeeEmploymentDate'] as String,
  employeeAppointmentDate: json['employeeAppointmentDate'] as String,
  employeeEmploymentNumber: json['employeeEmploymentNumber'] as String,
  employeeRole: json['employeeRole'] as String,
  employeeStatus: json['employeeStatus'] as String,
  totalTransaction: (json['totalTransaction'] as num).toInt(),
  suspendedTransaction: (json['suspendedTransaction'] as num).toInt(),
  inProcessTransaction: (json['inProcessTransaction'] as num).toInt(),
  rejectedTransaction: (json['rejectedTransaction'] as num).toInt(),
  convertedTransaction: (json['convertedTransaction'] as num).toInt(),
  exceptionallyConvertedTransaction:
      (json['exceptionallyConvertedTransaction'] as num).toInt(),
);

Map<String, dynamic> _$EmployeeDetailesPageEntityToJson(
  EmployeeDetailesPageEntity instance,
) => <String, dynamic>{
  'message': instance.message,
  'employeeID': instance.employeeID,
  'employeeUrlImage': instance.employeeUrlImage,
  'employeeFirstName': instance.employeeFirstName,
  'employeeLasttName': instance.employeeLasttName,
  'employeeFathertName': instance.employeeFathertName,
  'employeeMotherName': instance.employeeMotherName,
  'employeeBirthDate': instance.employeeBirthDate,
  'employeeBirthPlace': instance.employeeBirthPlace,
  'employeeNationalID': instance.employeeNationalID,
  'employeePhone': instance.employeePhone,
  'employeeTelePhone': instance.employeeTelePhone,
  'employeeEmail': instance.employeeEmail,
  'employeeAdress': instance.employeeAdress,
  'employeeEmploymentDate': instance.employeeEmploymentDate,
  'employeeAppointmentDate': instance.employeeAppointmentDate,
  'employeeEmploymentNumber': instance.employeeEmploymentNumber,
  'employeeRole': instance.employeeRole,
  'employeeStatus': instance.employeeStatus,
  'totalTransaction': instance.totalTransaction,
  'suspendedTransaction': instance.suspendedTransaction,
  'inProcessTransaction': instance.inProcessTransaction,
  'rejectedTransaction': instance.rejectedTransaction,
  'convertedTransaction': instance.convertedTransaction,
  'exceptionallyConvertedTransaction':
      instance.exceptionallyConvertedTransaction,
  'transactions': instance.transactions,
};

Transactions _$TransactionsFromJson(Map<String, dynamic> json) => Transactions(
  transactionID: json['transactionID'] as String,
  transactionName: json['transactionName'] as String,
  nameUserSubmaitTransaction: json['nameUserSubmaitTransaction'] as String,
  nationalId: json['nationalId'] as String,
  dateSubmaitTransaction: json['dateSubmaitTransaction'] as String,
  dateReceiveTransaction: json['dateReceiveTransaction'] as String,
  dateEndTransaction: json['dateEndTransaction'] as String?,
  statusTransaction: json['statusTransaction'] as String,
);

Map<String, dynamic> _$TransactionsToJson(Transactions instance) =>
    <String, dynamic>{
      'transactionID': instance.transactionID,
      'transactionName': instance.transactionName,
      'nameUserSubmaitTransaction': instance.nameUserSubmaitTransaction,
      'nationalId': instance.nationalId,
      'dateSubmaitTransaction': instance.dateSubmaitTransaction,
      'dateReceiveTransaction': instance.dateReceiveTransaction,
      'dateEndTransaction': instance.dateEndTransaction,
      'statusTransaction': instance.statusTransaction,
    };
