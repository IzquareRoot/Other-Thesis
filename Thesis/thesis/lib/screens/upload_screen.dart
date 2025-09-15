import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadPage extends StatefulWidget {
  final Function(File) onReceiptAdded;
  const UploadPage({required this.onReceiptAdded, super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  File? _pickedFile;
  final picker = ImagePicker();

  Future<void> _pickReceipt() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _pickedFile = File(picked.path));
  }

  void _saveReceipt() {
    if (_pickedFile != null) {
      widget.onReceiptAdded(_pickedFile!);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Receipt uploaded')));
      setState(() => _pickedFile = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Receipt")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _pickReceipt,
              child: const Text("Pick Receipt"),
            ),
            const SizedBox(height: 20),
            _pickedFile == null
                ? const Text("No receipt selected.")
                : Image.file(_pickedFile!, height: 200),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveReceipt,
              child: const Text("Save Receipt"),
            ),
          ],
        ),
      ),
    );
  }
}
