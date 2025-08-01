class Booking {
  final String name;
  final String phone;
  final String style;
  final String date;
  final String time;
  final String payment;
  final String? detail;

  Booking({
    required this.name,
    required this.phone,
    required this.style,
    required this.date,
    required this.time,
    required this.payment,
    this.detail,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'style': style,
      'date': date,
      'time': time,
      'payment': payment,
      'detail': detail,
    };
  }

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      name: json['name'],
      phone: json['phone'],
      style: json['style'],
      date: json['date'],
      time: json['time'],
      payment: json['payment'],
      detail: json['detail'],
    );
  }

  Booking copyWith({
    String? name,
    String? phone,
    String? style,
    String? date,
    String? time,
    String? payment,
    String? detail,
  }) {
    return Booking(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      style: style ?? this.style,
      date: date ?? this.date,
      time: time ?? this.time,
      payment: payment ?? this.payment,
      detail: detail ?? this.detail,
    );
  }

  @override
  String toString() {
    return 'Booking(name: $name, phone: $phone, style: $style, date: $date, time: $time, payment: $payment, detail: $detail)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Booking &&
        other.name == name &&
        other.phone == phone &&
        other.style == style &&
        other.date == date &&
        other.time == time &&
        other.payment == payment &&
        other.detail == detail;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    phone.hashCode ^
    style.hashCode ^
    date.hashCode ^
    time.hashCode ^
    payment.hashCode ^
    (detail?.hashCode ?? 0);
  }
}
