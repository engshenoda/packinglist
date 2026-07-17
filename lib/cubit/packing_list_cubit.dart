import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/packing_item.dart';
import 'packing_list_state.dart';

class PackingListCubit extends Cubit<PackingListState> {
  PackingListCubit() : super(PackingListInitial()) {
    _loadInitialData();
  }

  void _loadInitialData() async {
    emit(PackingListLoading(items: state.items));
    // Simulate fetching data from local storage or API
    await Future.delayed(const Duration(milliseconds: 500));
    emit(const PackingListLoaded(items: []));
  }

  void toggleItemPacked(String id) {
    final updatedItems = state.items.map((item) {
      if (item.id == id) {
        return item.copyWith(isPacked: !item.isPacked);
      }
      return item;
    }).toList();

    emit(PackingListLoaded(items: updatedItems));
  }

  void addItem(String title) {
    if (title.trim().isEmpty) return;

    final newItem = PackingItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      icon: Icons.card_travel,
      isPacked: false,
    );

    final updatedItems = List<PackingItem>.from(state.items)..add(newItem);
    emit(PackingListLoaded(items: updatedItems));
  }

  void uncheckAll() {
    final updatedItems = state.items.map((item) {
      return item.copyWith(isPacked: false);
    }).toList();

    emit(PackingListLoaded(items: updatedItems));
  }

  void deleteItem(String id) {
    final updatedItems = state.items.where((item) => item.id != id).toList();
    emit(PackingListLoaded(items: updatedItems));
  }

  void deleteAllItems() {
    emit(const PackingListLoaded(items: []));
  }
}
