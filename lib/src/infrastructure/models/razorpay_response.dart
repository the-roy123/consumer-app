class RazorpayResult {
  final String orderId;
  final String amount;
  final String status;

  RazorpayResult({
    required this.orderId,
    required this.amount,
    required this.status,
  });

  factory RazorpayResult.fromJson(Map<String, dynamic> json) {
    return RazorpayResult(
      orderId: json['order_id'],
      status: json['status'],
      amount: json['amount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': this.orderId,
      'status': this.status,
      'amount': this.amount,
    };
  }
}
