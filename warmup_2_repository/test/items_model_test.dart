import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_2_repository/main.dart';

class ControlledRepository implements ItemsRepository {
  ControlledRepository(this.result);
  final Future<List<String>> Function() result;

  @override
  Future<List<String>> fetchItems() => result();
}

void main() {
  group('ItemsModel', () {
    test('moves to data when repository returns items', () async {
      final model = ItemsModel(
        ControlledRepository(() async => ['Book A']),
      );

      await model.load();

      expect(model.status, ItemsStatus.data);
      expect(model.items, ['Book A']);
    });

    test('moves to empty when repository returns no items', () async {
      final model = ItemsModel(
        ControlledRepository(() async => []),
      );

      await model.load();

      expect(model.status, ItemsStatus.empty);
    });

    test('moves to error when repository throws', () async {
      final model = ItemsModel(
        ControlledRepository(() async => throw Exception('offline')),
      );

      await model.load();

      expect(model.status, ItemsStatus.error);
      expect(model.errorMessage, contains('offline'));
    });
  });
}
