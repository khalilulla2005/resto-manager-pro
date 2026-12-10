class PaymentModel {
  final String id;
  final String orderId;
  final double amount;
  final PaymentMethod method;
  final String? phonePeTransactionId;
  final PaymentStatus status;
  final DateTime timestamp;

  PaymentModel({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.method,
    this.phonePeTransactionId,
    required this.status,
    required this.timestamp,
  });

  factory PaymentModel.fromMap(Map<String, dynamic> map, String documentId) {
    return PaymentModel(
      id: documentId,
      orderId: map['orderId'] as String,
      amount: (map['amount'] as num).toDouble(),
      method: PaymentMethod.values[map['methodIndex'] ?? 0],
      phonePeTransactionId: map['phonePeTransactionId'] as String?,
      status: PaymentStatus.values[map['status Index'] ?? 0],
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'amount': amount,
      'methodIndex': method.index,
      'phonePeTransactionId': phonePeTransactionId,
      'status Index': status.index,
      'timestamp': timestamp,
    };
  }
}

enum PaymentMethod { cash, upi, split }
enum PaymentStatus { pending, success, failed }