import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:packinglist/screen/home_screen.dart';
import 'cubit/packing_list_cubit.dart';

void main() {
  runApp(const PackingListApp());
}

class PackingListApp extends StatelessWidget {
  const PackingListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Packing List',
      theme: ThemeData(
        primaryColor: const Color(0xFF0C5A86),
        fontFamily: 'Roboto', // Default but keeping it clean
      ),
      home: BlocProvider(
        create: (context) => PackingListCubit(),
        child: const HomeScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
