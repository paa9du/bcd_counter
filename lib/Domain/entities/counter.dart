// Why?
// Entity = business object.
// Counter represents the business concept → a number that can increase.
// Equatable lets us compare two objects easily.

import 'package:equatable/equatable.dart';

class Counter extends Equatable {
  final int value;
  const Counter(this.value);

  @override
  List<Object?> get props => [value];
  // props tells Equatable: “when comparing two Counter objects, compare them based on this list of properties.”
}
