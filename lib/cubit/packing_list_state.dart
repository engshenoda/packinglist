import '../models/packing_item.dart';

abstract class PackingListState {
  final List<PackingItem> items;

  const PackingListState({required this.items});

  int get totalItems => items.length;
  int get packedItemsCount => items.where((item) => item.isPacked).length;
  int get progressPercentage => totalItems == 0 ? 0 : ((packedItemsCount / totalItems) * 100).round();
  double get progressFraction => totalItems == 0 ? 0 : packedItemsCount / totalItems;
}

class PackingListInitial extends PackingListState {
  PackingListInitial() : super(items: const []);
}

class PackingListLoading extends PackingListState {
  const PackingListLoading({required super.items});
}

class PackingListLoaded extends PackingListState {
  const PackingListLoaded({required super.items});
}

class PackingListError extends PackingListState {
  final String message;
  const PackingListError({required super.items, required this.message});
}
