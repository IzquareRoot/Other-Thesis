import 'dart:io';

import 'package:flutter/material.dart';
import 'screens/upload_screen.dart';
import 'screens/receipt_page.dart';
import 'screens/settings_page.dart';
import 'screens/dashboard_screen.dart';

class Home extends StatefulWidget {
  final VoidCallback onLogout;

  const Home({required this.onLogout, super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;
  bool _isDarkMode = true;
  final List<File> _receiptFiles = [];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _addReceipt(File receipt) {
    setState(() {
      _receiptFiles.insert(0, receipt);
    });
  }

  void _deleteReceipt(int index) {
    setState(() {
      _receiptFiles.removeAt(index);
    });
  }

  void _editReceipt(int index) {
    // Implement editing logic here
  }

  void _toggleDarkMode(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  void _logOut() {
    widget.onLogout();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      DashboardScreen(username: "User123", receipts: _receiptFiles),
      UploadPage(onReceiptAdded: _addReceipt),
      ReceiptsPage(
        receipts: _receiptFiles,
        onDelete: _deleteReceipt,
        onEdit: _editReceipt,
      ),
      SettingsPage(
        isDarkMode: _isDarkMode,
        onThemeChanged: _toggleDarkMode,
        onLogout: _logOut,
      ),
    ];

    return MaterialApp(
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        body: pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: "Dashboard",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.upload_file),
              label: "Upload",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt),
              label: "Receipts",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
