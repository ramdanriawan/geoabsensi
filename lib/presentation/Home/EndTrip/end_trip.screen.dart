import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'controllers/end_trip.controller.dart';

class EndTripScreen extends GetView<EndTripController> {
  const EndTripScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EndTripScreen'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'EndTripScreen is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
