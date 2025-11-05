import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Order Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

// Sample order
final Map<String, dynamic> sampleOrder = {
  'orderId': '1234',
  'items': ['Pizza', 'Coke', 'Burger'],
  'total': 25.50,
  'paymentType': 'Bkash',
};

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("QR Order Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Complete Order & Generate QR"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          OrderCompleteScreen(order: sampleOrder)),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Scan QR"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ScanQrScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Generate QR with **human-readable text**
class OrderCompleteScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  OrderCompleteScreen({required this.order});

  @override
  Widget build(BuildContext context) {
    // Convert order to **human-readable string**
    String qrText ="Order ID: ${order['orderId']}\nItem names: ${order['items'].join(', ')}\nTotal price: \$${order['total']}\nPayment type: ${order['paymentType']}";

    return Scaffold(
      appBar: AppBar(title: Text("Order Complete")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Show this QR to scan for order details"),
            SizedBox(height: 20),
            QrImageView(
              data: qrText, // store formatted text in QR
              version: QrVersions.auto,
              size: 250,
            ),
          ],
        ),
      ),
    );
  }
}

// Scan QR and display text as is
class ScanQrScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Scan QR Code")),
      body: MobileScanner(
        controller: MobileScannerController(),
      
        onDetect: (capture) {
          final barcodes = capture.barcodes;
          if (barcodes.isEmpty) return;

          final String? qrData = barcodes.first.rawValue;
          if (qrData != null) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text("Order Details"),
                content: Text(qrData), // display text directly
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("OK"),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
