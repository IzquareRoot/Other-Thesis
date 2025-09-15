import 'dart:io';

import 'package:flutter/material.dart';

class ReceiptsPage extends StatelessWidget {
  final List<File> receipts;
  final Function(int) onDelete;
  final Function(int) onEdit;

  const ReceiptsPage({
    required this.receipts,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Receipts')),
      body: receipts.isEmpty
          ? const Center(child: Text('No receipts uploaded yet.'))
          : ListView.builder(
              itemCount: receipts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.file(
                    receipts[index],
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text('Receipt #${index + 1}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => onEdit(index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => onDelete(index),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
