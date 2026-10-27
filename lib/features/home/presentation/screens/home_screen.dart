import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/features/home/presentation/manager/home_trips_cubit/home_trips_cubit.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_topbar_widget.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_trips_widget.dart';
import 'package:isnad_worker/features/notification/presentation/manager/unread_notifications_count_cubit.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_updates_cubit/trip_updates_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeTripsCubit()..getTrips()),
        BlocProvider(
          create: (_) => UnreadNotificationsCountCubit()..fetchUnreadCount(),
        ),
      ],
      child: BlocListener<TripUpdatesCubit, TripUpdatesState>(
        listener: (context, _) =>
            context.read<HomeTripsCubit>().getTrips(forceRefresh: true),
        child: Scaffold(
          body: Column(
            children: [
              HomeTopBarWidget(searchController: _searchController),
              Expanded(
                child: HomeTripsWidget(searchController: _searchController),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
