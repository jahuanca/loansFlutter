class MarkNotificationSentRequest {
  int id;

  /// whatsappNotificationChannel o smsNotificationChannel.
  String channel;

  MarkNotificationSentRequest({
    required this.id,
    required this.channel,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'channel': channel,
      };
}
