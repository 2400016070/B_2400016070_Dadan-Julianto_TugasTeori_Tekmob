import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQRPage extends StatefulWidget {
  const ScanQRPage({super.key});

  @override
  State<ScanQRPage> createState() => _ScanQRPageState();
}

class _ScanQRPageState extends State<ScanQRPage> {
  String scannedResult = "Belum ada hasil";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR Code")),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final List<Barcode> barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  final String? barcode = barcodes.first.rawValue;
                  if (barcode != null) {
                    setState(() {
                      scannedResult = barcode;
                    });
                  }
                }
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            color: Colors.grey[200],
            child: Text(
              "Hasil Scan:\n$scannedResult",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}