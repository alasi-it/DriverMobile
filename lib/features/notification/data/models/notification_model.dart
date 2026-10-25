class NotificationModel {
  final String id;
  final String title;
  final String message;
  final bool isRead;
  final bool requiresAction;
  final String? referenceId;
  final String? eventType;
  final String? actionUrl;
  final String? definitionCode;
  final String? module;
  final String? severity;
  final String? targetSystem;
  final String? recipientType;
  final NotificationDataModel data;
  final String? createdById;
  final String? modifiedById;
  final DateTime? createdDate;
  final DateTime? modifiedDate;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.isRead,
    required this.requiresAction,
    this.referenceId,
    this.eventType,
    this.actionUrl,
    this.definitionCode,
    this.module,
    this.severity,
    this.targetSystem,
    this.recipientType,
    this.data = const NotificationDataModel(),
    this.createdById,
    this.modifiedById,
    required this.createdDate,
    this.modifiedDate,
  });

  bool get isWarning => severity == 'warning';

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      message: json['message'] as String? ?? '',
      isRead: json['isRead'] as bool? ?? false,
      requiresAction: json['requiresAction'] as bool? ?? false,
      referenceId: json['referenceId'] as String?,
      eventType: json['eventType'] as String?,
      actionUrl: json['actionUrl'] as String?,
      definitionCode: json['definitionCode'] as String?,
      module: json['module'] as String?,
      severity: json['severity'] as String?,
      targetSystem: json['targetSystem'] as String?,
      recipientType: json['recipientType'] as String?,
      data: NotificationDataModel.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
      createdById: json['createdById'] as String?,
      modifiedById: json['modifiedById'] as String?,
      createdDate: DateTime.tryParse(json['createdDate'] as String? ?? ''),
      modifiedDate: DateTime.tryParse(json['modifiedDate'] as String? ?? ''),
    );
  }

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      title: title,
      message: message,
      isRead: isRead ?? this.isRead,
      requiresAction: requiresAction,
      referenceId: referenceId,
      eventType: eventType,
      actionUrl: actionUrl,
      definitionCode: definitionCode,
      module: module,
      severity: severity,
      targetSystem: targetSystem,
      recipientType: recipientType,
      data: data,
      createdById: createdById,
      modifiedById: modifiedById,
      createdDate: createdDate,
      modifiedDate: modifiedDate,
    );
  }
}

class NotificationDataModel {
  final String? requestId;
  final String? requestNumber;
  final String? invoiceNumber;
  final String? amount;
  final DateTime? dueDate;

  const NotificationDataModel({
    this.requestId,
    this.requestNumber,
    this.invoiceNumber,
    this.amount,
    this.dueDate,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) {
    return NotificationDataModel(
      requestId: json['requestId']?.toString(),
      requestNumber: json['requestNumber']?.toString(),
      invoiceNumber: json['invoiceNumber']?.toString(),
      amount: json['amount']?.toString(),
      dueDate: DateTime.tryParse(json['dueDate']?.toString() ?? ''),
    );
  }
}
