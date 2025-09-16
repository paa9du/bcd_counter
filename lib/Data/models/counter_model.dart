// Why?
// Converts raw data (API/DB/JSON) into Entity (Counter).
// In real apps → we’ll get/save from API or local DB.

import 'package:bcd_counter/Domain/entities/counter.dart';

class CounterModel extends Counter {
  const CounterModel(int value) : super(value);
  factory CounterModel.fromJson(Map<String, dynamic> json) {
    return CounterModel(json['value']);
  }

  Map<String, dynamic> toJson() => {'value': value};
}
