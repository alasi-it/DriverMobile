import 'package:flutter/material.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_topbar_widget.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_trips_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          HomeTopBarWidget(),
          Expanded(child: HomeTripsWidget()),
        ],
      ),
    );
  }
}
