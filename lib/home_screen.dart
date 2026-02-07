import 'package:flutter/material.dart';

import 'package:get/route_manager.dart';
import 'package:get/utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple.shade700,
        title: const Text(
          "Getx Tutorial",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          ListTile(title: Text('message'.tr), subtitle: Text('name'.tr)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => Get.updateLocale(Locale('en', 'US')),
                child: Text("English"),
              ),
              ElevatedButton(
                onPressed: () => Get.updateLocale(Locale('ur', 'PK')),
                child: Text("Urdu"),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        child: const Icon(Icons.add),
        onPressed: () {},
      ),
    );
  }
}
