class AmountData {
  final String id;
  final String amount;
  final String priority;

  AmountData({
    required this.id,
    required this.amount,
    required this.priority,
  });

  factory AmountData.fromJson(Map<String, dynamic> json) {
    return AmountData(
      id: json['id'] ?? '',
      amount: json['amount'] ?? '',
      priority: json['priority'] ?? '',
    );
  }
}

class AmountResponse {
  final bool status;
  final List<AmountData> data;
  final String message;

  AmountResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory AmountResponse.fromJson(Map<String, dynamic> json) {
    return AmountResponse(
      status: json['status'] ?? false,
      data: (json['data'] as List)
          .map((item) => AmountData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
    );
  }
}
