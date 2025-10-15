import 'package:flutter/material.dart';
import '../../../core/api/api_service.dart';
import '../../../shared/widgets/loader.dart';
import '../../../core/error/error_handler.dart';

class TripPage extends StatefulWidget {
  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {
  final _formKey = GlobalKey<FormState>();
  final startController = TextEditingController();
  final destController = TextEditingController();
  final daysController = TextEditingController();
  final budgetController = TextEditingController();

  bool loading = false;
  Map<String, dynamic>? trip;

  void _generateTrip() async {
    setState(() => loading = true);
    try {
      final response = await ApiService.post(
        'http://10.0.2.2:5000/api/trips/generate', // For Android emulator
        {
          "start": startController.text,
          "destination": destController.text,
          "days": int.parse(daysController.text),
          "budget": int.parse(budgetController.text),
        },
      );
      setState(() {
        trip = response['trip'];
      });
    } catch (error) {
      ErrorHandler.showError(context, error);
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Trip Planner')),
    body: Padding(
      padding: EdgeInsets.all(16),
      child: loading ? Loader(message: "Generating trip...") : Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(controller: startController, decoration: InputDecoration(labelText: "Start")),
            TextFormField(controller: destController, decoration: InputDecoration(labelText: "Destination")),
            TextFormField(controller: daysController, decoration: InputDecoration(labelText: "Days"), keyboardType: TextInputType.number),
            TextFormField(controller: budgetController, decoration: InputDecoration(labelText: "Budget"), keyboardType: TextInputType.number),
            SizedBox(height: 16),
            ElevatedButton(onPressed: _generateTrip, child: Text("Generate Trip")),
            if (trip != null) ...[
              Divider(),
              Text("Trip Created:", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(trip.toString())
            ]
          ],
        ),
      ),
    ),
  );
}
