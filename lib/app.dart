import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/state/app_state.dart';
import 'features/trip/ui/trip_page.dart';

class TripApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => AppState(),
    child: MaterialApp(
      title: 'Trip Planner',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: TripPage(),
    ),
  );
}
