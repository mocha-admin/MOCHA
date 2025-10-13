import 'package:flutter/material.dart';

class AdminReportScreen extends StatelessWidget {
  const AdminReportScreen({super.key, this.reportId = 'R-001'});
  final String reportId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('신고 상세 · $reportId')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '신고 번호: $reportId',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            const Text('내용: ...'),
            const Spacer(),
            Row(
              children: [
                FilledButton(
                  onPressed: () {
                    /* 처리 완료 */
                  },
                  child: const Text('처리 완료'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('닫기'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
