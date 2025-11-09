import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Order Tracking Page",
      home: OrderTracking(),
    );
  }
}

class OrderTracking extends StatefulWidget {
  const OrderTracking({super.key});

  @override
  State<OrderTracking> createState() => _OrderTrackingState();
}

class _OrderTrackingState extends State<OrderTracking> {
  int currentStage = 1;
  final int totalStages = 4;

  void nextStage() {
    setState(() {
      if (currentStage < totalStages) currentStage++;
    });
  }

  void resetOrder() {
    setState(() {
      currentStage = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📦 Order Tracking Page"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_bag, size: 100, color: Colors.teal),
            const SizedBox(height: 15),
            const Text(
              "Order ID: #ORD12345",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Item: Wireless Headphones",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: currentStage / totalStages,
              backgroundColor: Colors.grey[300],
              color: Colors.teal,
              minHeight: 10,
            ),
            const SizedBox(height: 20),
            Text(
              "Current Status: ${_getStatusText(currentStage)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: nextStage,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text("Next Stage"),
                ),
                ElevatedButton.icon(
                  onPressed: resetOrder,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getStatusText(int stage) {
    switch (stage) {
      case 1:
        return "Order Placed";
      case 2:
        return "Shipped";
      case 3:
        return "Out for Delivery";
      case 4:
        return "Delivered";
      default:
        return "";
    }
  }
}
