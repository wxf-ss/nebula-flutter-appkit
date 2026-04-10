import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/features/exam/data/mock_exam_repository.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_question.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_subject.dart';
import 'package:nebula_flutter_appkit/features/exam/ui/exam_practice_page.dart';

class ExamSubjectPage extends StatelessWidget {
  const ExamSubjectPage({super.key, required this.subject});

  final ExamSubject subject;

  @override
  Widget build(BuildContext context) {
    final List<ExamQuestion> questions = const MockExamRepository().getQuestions(subject);

    return Scaffold(
      appBar: AppBar(title: Text('${subject.label} 历年题')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '当前题量：${questions.length} 题',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (BuildContext context, int index) {
                  final q = questions[index];
                  return Card(
                    child: ListTile(
                      title: Text('${q.province}${q.year} 省考'),
                      subtitle: Text(
                        q.stem,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<ExamPracticePage>(
                      builder: (_) => ExamPracticePage(
                        subject: subject,
                        questions: questions,
                      ),
                    ),
                  );
                },
                child: const Text('开始做题'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
