class PaymentPreviewModel {
  int price;
  int tax;
  int discount;
  int total;

  PaymentPreviewModel({
    required this.price,
    required this.tax,
    required this.discount,
    required this.total,
  });

  factory PaymentPreviewModel.fromJson(Map<String, dynamic> json) {
    return PaymentPreviewModel(
      price: json['price'],
      tax: json['tax'],
      discount: json['discount'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'price': price, 'tax': tax, 'discount': discount, 'total': total};
  }
}
