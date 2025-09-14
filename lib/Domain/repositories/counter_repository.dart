// Why?
// Defines what we need from a repository (contract).
// No implementation here → keeps Domain layer independent.
// (Abstract Contract)

// Defines what operations are possible, but not how they are done.

import '../entities/counter.dart';

abstract class CounterRepository {
  Future<Counter> getCounter(); // from DB, API, shared prefs, anything
  Future<void> saveCounter(Counter counter);
}
