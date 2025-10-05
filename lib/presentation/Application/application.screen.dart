import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'controllers/application.controller.dart';

class ApplicationScreen extends GetView<ApplicationController> {
  const ApplicationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ApplicationScreen'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ApplicationScreen is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
