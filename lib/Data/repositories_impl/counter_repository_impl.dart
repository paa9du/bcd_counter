// Why?
// Implements contract from Domain (CounterRepository).
// Here I used simple in-memory storage (variable).
// In real apps → connect to API, SharedPreferences, Hive, etc.

import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';
import '../models/counter_model.dart';

class CounterRepositoryImpl implements CounterRepository {
  CounterModel _storage = const CounterModel(0);

  @override
  Future<Counter> getCounter() async => _storage as Counter;

  @override
  Future<void> saveCounter(Counter counter) async {
    _storage = CounterModel(counter.value);
  }
}
