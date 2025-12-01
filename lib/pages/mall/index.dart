// lib/pages/mall_page.dart
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class MallPage extends StatelessWidget {
  const MallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('mall'.tr())),
      body: Center(
        child: Text('Mall Page - 商品列表', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}