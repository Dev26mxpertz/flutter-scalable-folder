import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  final String? message;
  const Loader({this.message});
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(),
        if (message != null) SizedBox(height: 12),
        if (message != null) Text(message!)
      ],
    ),
  );
}
