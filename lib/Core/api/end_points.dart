class EndPoints {
  static const String baseUrl = "https://enjaz.anisth.com/api";
  static const String imageUrl = "https://enjaz.anisth.com/api";

  //Auth
  static const String loginUrl = "$baseUrl/citizen/auth/login";
  static const String logOutUrl = "$baseUrl/citizen/auth/logout";

  //control panel
  static const String transactionsStatsUrl =
      "$baseUrl/v1/transactions/division-head/stats";
  static const String divisionPerformanceUrl =
      "$baseUrl/v1/transactions/division-head/performance";
  static const String complaintsStatsUrl =
      "$baseUrl/v1/complaints/unit-head/stats";

  //transactions
  static const String transactionsPageUrl =
      "$baseUrl/v1/transactions/division-head/list";
  static const String detailesTransactionsPageUrl =
      "$baseUrl/v1/transactions/show/";
  static const String changeStatusUrl = "$baseUrl/v1/transactions/process";
  static const String addRepliyUrl = "$baseUrl/v1/transactions/comments/";

  //notification
  static const String notificationUrl = "$baseUrl/v1/notifications/employee";
  static const String getNumberNotificationsUrl =
      "$baseUrl/v1/notifications/unread-count";

  // employees
  static const String employeesPageUrl = "$baseUrl/v1/user-assignments/my-team";
  static const String employeeDetailesPageUrl =
      "$baseUrl/v1/transactions/employees/";

  //complaints
  static const String complaintsPageUrl =
      "$baseUrl/v1/complaints/unit-head/list";
  static const String detailesComplaintsPageUrl =
      "$baseUrl/v1/complaints/unit-head/show/";
  static const String complaintChangeStatusUrl =
      "$baseUrl/v1/complaints/unit-head/process";
  static const String complaintAddRepliyUrl =
      "$baseUrl/v1/complaints/unit-head/comment/";
}
