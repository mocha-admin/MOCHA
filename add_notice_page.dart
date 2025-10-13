// ignore_for_file: use_build_context_synchronously
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddNoticePage extends StatelessWidget {
  const AddNoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('공지사항 등록')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: '제목'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(labelText: '내용'),
              maxLines: 6,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                final title = titleController.text.trim();
                final content = contentController.text.trim();
                if (title.isEmpty || content.isEmpty) return;

                await FirebaseFirestore.instance.collection('notices').add({
                  'title': title,
                  'content': content,
                  'createdAt': Timestamp.now(),
                });

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('등록되었습니다')));
                if (!context.mounted) return;
                Navigator.of(context).pop(true);
              },
              child: const Text('등록'),
            ),
          ],
        ),
      ),
    );
  }
}
