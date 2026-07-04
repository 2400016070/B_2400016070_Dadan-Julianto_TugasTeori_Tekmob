import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class GenerateQRCodePage extends StatefulWidget {
  const GenerateQRCodePage({super.key});

  @override
  State<GenerateQRCodePage> createState() => _GenerateQRCodePageState();
}

class _GenerateQRCodePageState extends State<GenerateQRCodePage> {
  String qrData = "https://is.uad.ac.id"; 
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR Code")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            QrImageView(
              data: qrData, 
              version: QrVersions.auto, 
              size: 250,
            ),
            const SizedBox(height: 30),
            
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Masukkan Teks atau URL baru",
                hintText: "Contoh: https://google.com atau Nama kamu",
              ),
              onChanged: (value) {
                setState(() {
                 
                  qrData = value.isEmpty ? "https://is.uad.ac.id" : value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}