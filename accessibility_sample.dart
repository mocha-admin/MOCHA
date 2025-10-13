import 'package:flutter/material.dart';

class AccessibilitySample extends StatelessWidget {
  const AccessibilitySample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('접근성 샘플')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Semantics(
              label: '큰 텍스트',
              child: Text(
                '접근성 테스트',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).textScaler.scale(32),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('버튼'),
            ),
          ],
        ),
      ),
    );
  }
}
