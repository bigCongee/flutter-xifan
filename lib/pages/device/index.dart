// lib/pages/device_page.dart
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class DevicePage extends StatelessWidget {
  const DevicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('device'.tr())),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Device List', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                // 模拟请求权限
                // PermissionHelper.requestBluetooth();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('蓝牙权限请求（模拟）')),
                );
              },
              child: Text('Request Bluetooth'),
            ),
          ],
        ),
      ),
    );
  }
}