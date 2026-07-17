import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/packing_list_cubit.dart';
import '../cubit/packing_list_state.dart';
import '../widgets/packing_list_item.dart';
import '../widgets/progress_header.dart';
import '../widgets/empty_packing_list.dart';
import '../widgets/add_item_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<PackingListCubit, PackingListState>(
          builder: (context, state) {
            return Column(
              children: [
                ProgressHeader(
                  total: state.totalItems,
                  packed: state.packedItemsCount,
                  percentage: state.progressPercentage,
                  fraction: state.progressFraction,
                  onClearAll: () {
                    context.read<PackingListCubit>().deleteAllItems();
                  },
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: state is PackingListLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: Color(0xFF00BFFF)),
                        )
                      : state.items.isEmpty
                          ? const EmptyPackingList()
                      : ListView.builder(
                          itemCount: state.items.length,
                          itemBuilder: (context, index) {
                            final item = state.items[index];
                            return Dismissible(
                              key: Key(item.id),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) {
                                context.read<PackingListCubit>().deleteItem(item.id);
                              },
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 24),
                                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.delete, color: Colors.red),
                              ),
                              child: PackingListItem(
                                item: item,
                                onToggle: () {
                                  context.read<PackingListCubit>().toggleItemPacked(item.id);
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final cubit = context.read<PackingListCubit>();
          showDialog(
            context: context,
            builder: (dialogContext) {
              return AddItemDialog(
                onSubmit: (text) {
                  cubit.addItem(text);
                },
              );
            },
          );
        },
        backgroundColor: const Color(0xFF00BFFF),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }
}
