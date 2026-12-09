import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ItemsModel(FakeItemsRepository()),
      child: const RepositoryDemoApp(),
    ),
  );
}

abstract class ItemsRepository {
  Future<List<String>> fetchItems();
}

class FakeItemsRepository implements ItemsRepository {
  FakeItemsRepository({
    this.shouldFail = false,
    this.items = const ['Clean architecture', 'Flutter testing', 'Dart basics'],
    this.delay = const Duration(milliseconds: 500),
  });

  bool shouldFail;
  List<String> items;
  final Duration delay;

  @override
  Future<List<String>> fetchItems() async {
    await Future<void>.delayed(delay);
    if (shouldFail) {
      throw Exception('The fake repository was configured to fail.');
    }
    return items;
  }
}

enum ItemsStatus { loading, error, empty, data }

class ItemsModel extends ChangeNotifier {
  ItemsModel(this._repository);

  final ItemsRepository _repository;

  // Exposed only for this small demonstration's failure toggle.
  FakeItemsRepository? get _repositoryForDemo =>
      _repository is FakeItemsRepository ? _repository as FakeItemsRepository : null;

  ItemsStatus status = ItemsStatus.loading;
  List<String> items = const [];
  String? errorMessage;

  Future<void> load() async {
    status = ItemsStatus.loading;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.fetchItems();
      items = result;
      status = result.isEmpty ? ItemsStatus.empty : ItemsStatus.data;
    } catch (error) {
      errorMessage = error.toString();
      status = ItemsStatus.error;
    }

    notifyListeners();
  }
}

class RepositoryDemoApp extends StatefulWidget {
  const RepositoryDemoApp({super.key});

  @override
  State<RepositoryDemoApp> createState() => _RepositoryDemoAppState();
}

class _RepositoryDemoAppState extends State<RepositoryDemoApp> {
  @override
  void initState() {
    super.initState();
    // Start the first load after the provider has been created.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ItemsModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Repository States',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const ItemsScreen(),
    );
  }
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ItemsModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Repository states'),
        actions: [
          IconButton(
            tooltip: 'Toggle empty response',
            icon: const Icon(Icons.list_alt),
            onPressed: () {
              final repository = context.read<ItemsModel>()._repositoryForDemo;
              if (repository != null) {
                repository.items = repository.items.isEmpty
                    ? ['A sample book']
                    : [];
                context.read<ItemsModel>().load();
              }
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: switch (model.status) {
            ItemsStatus.loading => const CircularProgressIndicator(),
            ItemsStatus.error => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 8),
                  Text(model.errorMessage ?? 'Something went wrong.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.read<ItemsModel>().load(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ItemsStatus.empty => const Text('No items found.'),
            ItemsStatus.data => ListView(
                shrinkWrap: true,
                children: [
                  for (final item in model.items)
                    ListTile(leading: const Icon(Icons.book), title: Text(item)),
                ],
              ),
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Demo control: toggle the fake repository's failure mode.
          final repository = context.read<ItemsModel>()._repositoryForDemo;
          if (repository != null) {
            repository.shouldFail = !repository.shouldFail;
            context.read<ItemsModel>().load();
          }
        },
        label: const Text('Toggle fake failure'),
        icon: const Icon(Icons.sync_problem),
      ),
    );
  }
}
