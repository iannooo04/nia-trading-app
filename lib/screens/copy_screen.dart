import 'package:flutter/material.dart';
import '../widgets/copy/copy_top_bar.dart';

class CopyScreen extends StatelessWidget {
  const CopyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0e1514),
      appBar: CopyTopBar(),
      body: Center(
        child: Text(
          '카피트레이딩 화면 (준비중)',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
