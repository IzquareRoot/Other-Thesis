import 'dart:io';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final String username;
  final List<File> receipts;

  const DashboardScreen({
    super.key,
    required this.username,
    this.receipts = const [],
  });

  @override
  Widget build(BuildContext context) {
    // Calculate summary metrics
    final int totalReceipts = receipts.length;
    // For demo, assume total spend and items are zero or use real logic if available
    final String totalSpend = '₱0.00';
    final String topCategory = '-';
    final String percentTopCategory = '0%';
    final String itemsThisMonth = '0 items';

    return Scaffold(
      backgroundColor: const Color(0xFF121421), // dark theme bg color
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2235),
        title: const Text('Receipt Manager'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back, $username!',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSummaryCard(
                  'Total Spend',
                  totalSpend,
                  '$totalReceipts receipts',
                ),
                _buildSummaryCard(
                  'Top Category',
                  topCategory,
                  percentTopCategory,
                ),
                _buildSummaryCard('This Month', totalSpend, itemsThisMonth),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _buildSectionCard(
                      'Spending by Category',
                      child: Text(
                        'Chart updates live',
                        style: TextStyle(color: Colors.grey.shade400),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSectionCard(
                      'Recent Receipts',
                      child: receipts.isEmpty
                          ? Text(
                              'No receipts yet.',
                              style: TextStyle(color: Colors.grey.shade400),
                            )
                          : ListView.builder(
                              itemCount: receipts.length > 5
                                  ? 5
                                  : receipts.length,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  leading: Image.file(
                                    receipts[index],
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  title: Text(
                                    'Receipt #${index + 1}',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                );
                              },
                            ),
                      action: TextButton(
                        onPressed: () {
                          // Navigation to receipts page or export functionality
                        },
                        child: const Text('Export CSV'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String mainValue, String subtitle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      width: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF1F2235),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            mainValue,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    String title, {
    required Widget child,
    Widget? action,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2235),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              if (action != null) action,
            ],
          ),
          const SizedBox(height: 12),
          Expanded(child: child),
        ],
      ),
    );
  }
}
