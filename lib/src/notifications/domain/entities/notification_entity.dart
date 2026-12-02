import 'dart:convert';

import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:utils/utils.dart';

List<NotificationEntity> notificationEntityFromJson(String str) =>
    List<NotificationEntity>.from(
        json.decode(str).map((x) => NotificationEntity.fromJson(x)));

class NotificationEntity {
  int id;
  int idNotificationType;
  int idCustomer;
  int? idLoan;
  int? idQuota;
  String messageWhatsapp;
  String messageSms;
  String? phone;
  DateTime referenceDate;
  int idStateNotification;
  String? channel;
  DateTime? sentAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  /// Solo llegan en el GET; PUT /notification/sent responde sin includes.
  NotificationTypeEntity? notificationType;
  NotificationCustomerEntity? customer;

  NotificationEntity({
    required this.id,
    required this.idNotificationType,
    required this.idCustomer,
    this.idLoan,
    this.idQuota,
    required this.messageWhatsapp,
    required this.messageSms,
    this.phone,
    required this.referenceDate,
    required this.idStateNotification,
    this.channel,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
    this.notificationType,
    this.customer,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) =>
      NotificationEntity(
        id: json['id'],
        idNotificationType: json['idNotificationType'],
        idCustomer: json['idCustomer'],
        idLoan: json['idLoan'],
        idQuota: json['idQuota'],
        messageWhatsapp: json['messageWhatsapp'],
        messageSms: json['messageSms'],
        phone: json['phone'],
        referenceDate: DateTime.parse(json['referenceDate']),
        idStateNotification: json['idStateNotification'],
        channel: json['channel'],
        sentAt: json['sentAt'] == null
            ? null
            : DateTime.parse(json['sentAt']).toLocal(),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt']).toLocal(),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt']).toLocal(),
        notificationType: json['NotificationType'] == null
            ? null
            : NotificationTypeEntity.fromJson(json['NotificationType']),
        customer: json['Customer'] == null
            ? null
            : NotificationCustomerEntity.fromJson(json['Customer']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'idNotificationType': idNotificationType,
        'idCustomer': idCustomer,
        'idLoan': idLoan,
        'idQuota': idQuota,
        'messageWhatsapp': messageWhatsapp,
        'messageSms': messageSms,
        'phone': phone,
        'referenceDate':
            referenceDate.format(formatDate: notificationDateFormat),
        'idStateNotification': idStateNotification,
        'channel': channel,
        'sentAt': sentAt?.toServer(),
        'createdAt': createdAt?.toServer(),
        'updatedAt': updatedAt?.toServer(),
        'NotificationType': notificationType?.toJson(),
        'Customer': customer?.toJson(),
      };
}

class NotificationTypeEntity {
  String code;
  String name;

  NotificationTypeEntity({
    required this.code,
    required this.name,
  });

  factory NotificationTypeEntity.fromJson(Map<String, dynamic> json) =>
      NotificationTypeEntity(
        code: json['code'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'name': name,
      };
}

/// El include solo trae name y lastName, por eso no se usa CustomerEntity
/// (su fromJson exige id, document, createdAt...).
class NotificationCustomerEntity {
  String name;
  String lastName;

  NotificationCustomerEntity({
    required this.name,
    required this.lastName,
  });

  String get fullName => '$name $lastName';

  factory NotificationCustomerEntity.fromJson(Map<String, dynamic> json) =>
      NotificationCustomerEntity(
        name: json['name'],
        lastName: json['lastName'],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'lastName': lastName,
      };
}
