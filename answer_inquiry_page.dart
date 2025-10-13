import 'package:flutter/material.dart';

class AnswerInquiryPage extends StatefulWidget {
  const AnswerInquiryPage({super.key});

  @override
  State<AnswerInquiryPage> createState() => _AnswerInquiryPageState();
}

class _AnswerInquiryPageState extends State<AnswerInquiryPage> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('문의 답변')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _ctrl,
              decoration: const InputDecoration(labelText: '답변 내용'),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: () {}, child: const Text('저장')),
          ],
        ),
      ),
    );
  }
}
