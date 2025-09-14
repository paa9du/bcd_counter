// Why?
// UseCase = application-specific business logic.
// Instead of writing logic directly in UI/Bloc, we isolate it here.
// Makes logic testable and reusable.


//Contain the actual business rules: what to do with the entities and repositories.

import '../entities/counter.dart';
import '../repositories/counter_repository.dart';

class IncrementCounter {
  final CounterRepository repository;
  IncrementCounter(this.repository);

  Future<Counter> call(Counter current) async {
    final newCounter = Counter(current.value + 1);
    await repository.saveCounter(newCounter);
    return newCounter;
  }
}
