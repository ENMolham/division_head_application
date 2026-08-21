import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:flutter/material.dart';

enum TransactionStatus {
  waitingPayment, // 0  - معاملات فقط
  newTransaction, // 1  - مشترك
  underReview, // 2  - مشترك
  suspended, // 3  - مشترك
  transferred, // 4  - معاملات فقط
  exceptionallyTransferred, // 5 - معاملات فقط
  rejected, // 6  - مشترك
  finished, // 7  - معاملات فقط
  autoTransferred, // 8  - شكاوى فقط
  processed, // 9  - شكاوى فقط
  returnedToPreviousOffice, // 10 - فقط معاملات
}

extension TransactionStatusX on TransactionStatus {
  static TransactionStatus fromCode(String code, {bool isTransaction = true}) {
    switch (code.trim()) {
      case "0":
        return TransactionStatus.waitingPayment;
      case "1":
        return TransactionStatus.newTransaction;
      case "2":
        return TransactionStatus.underReview;
      case "3":
        return TransactionStatus.suspended;
      case "4":
        return TransactionStatus.transferred;
      case "5":
        return TransactionStatus.exceptionallyTransferred;
      case "6":
        return TransactionStatus.rejected;
      case "7":
        return TransactionStatus.finished;
      case "8":
        return TransactionStatus.autoTransferred;
      case "9":
        return TransactionStatus.processed;
      case "10":
        return TransactionStatus.returnedToPreviousOffice;
      default:
        return TransactionStatus.newTransaction;
    }
  }

  String get code {
    switch (this) {
      case TransactionStatus.waitingPayment:
        return "0";
      case TransactionStatus.newTransaction:
        return "1";
      case TransactionStatus.underReview:
        return "2";
      case TransactionStatus.suspended:
        return "3";
      case TransactionStatus.transferred:
        return "4";
      case TransactionStatus.exceptionallyTransferred:
        return "5";
      case TransactionStatus.rejected:
        return "6";
      case TransactionStatus.finished:
        return "7";
      case TransactionStatus.autoTransferred:
        return "8";
      case TransactionStatus.processed:
        return "9";
      case TransactionStatus.returnedToPreviousOffice:
        return "10";
    }
  }

  String get label {
    switch (this) {
      case TransactionStatus.waitingPayment:
        return "انتظار الدفع";
      case TransactionStatus.newTransaction:
        return "جديدة";
      case TransactionStatus.underReview:
        return "قيد الدراسة";
      case TransactionStatus.suspended:
        return "معلقة";
      case TransactionStatus.transferred:
        return "محولة";
      case TransactionStatus.exceptionallyTransferred:
        return "محولة استثنائياً";
      case TransactionStatus.rejected:
        return "مرفوضة";
      case TransactionStatus.finished:
        return "منتهية";
      case TransactionStatus.autoTransferred:
        return "محولة تلقائياً";
      case TransactionStatus.processed:
        return "تمت المعالجة";
      case TransactionStatus.returnedToPreviousOffice:
        return "إعادة إلى المكتب السابق";
    }
  }

  Color get color {
    switch (this) {
      case TransactionStatus.waitingPayment:
        return ColorConstant.orange;
      case TransactionStatus.newTransaction:
        return ColorConstant.blue;
      case TransactionStatus.underReview:
        return ColorConstant.yellow;
      case TransactionStatus.suspended:
        return ColorConstant.orange;
      case TransactionStatus.transferred:
        return ColorConstant.green;
      case TransactionStatus.exceptionallyTransferred:
        return ColorConstant.bronze;
      case TransactionStatus.rejected:
        return ColorConstant.red;
      case TransactionStatus.finished:
        return ColorConstant.khaki;
      case TransactionStatus.autoTransferred:
        return ColorConstant.green;
      case TransactionStatus.processed:
        return ColorConstant.green;
      case TransactionStatus.returnedToPreviousOffice:
        return const Color(0xFF7E57C2);
    }
  }

  // الحالات المسموح الانتقال إليها حسب النوع
  List<TransactionStatus> allowedNextStatuses({bool isTransaction = true}) {
    if (isTransaction) {
      switch (this) {
        case TransactionStatus.newTransaction:
          return [TransactionStatus.underReview];
        case TransactionStatus.underReview:
          return [
            TransactionStatus.rejected,
            TransactionStatus.transferred,
            TransactionStatus.suspended,
            TransactionStatus.exceptionallyTransferred,
            TransactionStatus.returnedToPreviousOffice,
          ];
        case TransactionStatus.suspended:
          return [
            TransactionStatus.transferred,
            TransactionStatus.rejected,
            TransactionStatus.exceptionallyTransferred,
            TransactionStatus.returnedToPreviousOffice,
          ];
        case TransactionStatus.transferred:
        case TransactionStatus.exceptionallyTransferred:
        case TransactionStatus.rejected:
        case TransactionStatus.finished:
        case TransactionStatus.returnedToPreviousOffice:
        default:
          return [];
      }
    } else {
      // شكاوى
      switch (this) {
        case TransactionStatus.newTransaction:
          return [TransactionStatus.underReview];
        case TransactionStatus.underReview:
          return [
            TransactionStatus.rejected,
            TransactionStatus.processed,
            TransactionStatus.suspended,
          ];
        case TransactionStatus.suspended:
          return [TransactionStatus.processed, TransactionStatus.rejected];
        default:
          return [];
      }
    }
  }

  bool canChangeStatus({bool isTransaction = true}) =>
      allowedNextStatuses(isTransaction: isTransaction).isNotEmpty;
}

enum AttachmentRequirement { none, optional, required }

extension TransactionStatusAttachmentX on TransactionStatus {
  AttachmentRequirement get attachmentRequirement {
    switch (this) {
      case TransactionStatus.rejected:
        return AttachmentRequirement.required;
      case TransactionStatus.transferred:
      case TransactionStatus.exceptionallyTransferred:
      case TransactionStatus.processed:
        return AttachmentRequirement.optional;
      case TransactionStatus.suspended:
        return AttachmentRequirement.none;
      case TransactionStatus.returnedToPreviousOffice:
        return AttachmentRequirement.required;
      default:
        return AttachmentRequirement.none;
    }
  }
}
