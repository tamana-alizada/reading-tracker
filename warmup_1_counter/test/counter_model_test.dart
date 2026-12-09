import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_1_counter/main.dart';

void main() {
  group('CounterModel', () {
    test('starts at zero and changes in both directions', () {
      final model = CounterModel();

      expect(model.count, 0);
      model.increment();
      expect(model.count, 1);
      model.decrement();
      expect(model.count, 0);
    });

    test('notifies listeners when the count changes', () {
      final model = CounterModel();
      var notifications = 0;
      model.addListener(() => notifications++);

      model.increment();

      expect(notifications, 1);
    });
  });
}
