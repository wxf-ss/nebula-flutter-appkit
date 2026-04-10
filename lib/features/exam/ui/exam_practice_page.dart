import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_question.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_subject.dart';

class ExamPracticePage extends StatefulWidget {
  const ExamPracticePage({
    super.key,
    required this.subject,
    required this.questions,
  });

  final ExamSubject subject;
  final List<ExamQuestion> questions;

  @override
  State<ExamPracticePage> createState() => _ExamPracticePageState();
}

class _ExamPracticePageState extends State<ExamPracticePage> {
  int _index = 0;
  String? _selectedOption;
  bool _submitted = false;
  final TextEditingController _essayController = TextEditingController();

  ExamQuestion get _currentQuestion => widget.questions[_index];

  @override
  void dispose() {
    _essayController.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() {
      _submitted = true;
    });
  }

  void _nextQuestion() {
    if (_index >= widget.questions.length - 1) {
      return;
    }
    setState(() {
      _index += 1;
      _selectedOption = null;
      _submitted = false;
      _essayController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ExamQuestion q = _currentQuestion;
    final bool isEssay = q.type == QuestionType.essay;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subject.label} 练习'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: <Widget>[
            Text('题目 ${_index + 1}/${widget.questions.length} · ${q.province}${q.year} 省考'),
            const SizedBox(height: 12),
            Text(q.stem, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            if (!isEssay) ..._buildChoiceOptions(q),
            if (isEssay)
              TextField(
                controller: _essayController,
                minLines: 8,
                maxLines: 12,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '输入你的作答要点...',
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _submitted ? null : _submit,
              child: const Text('提交'),
            ),
            if (_submitted) ...<Widget>[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (!isEssay)
                        Text(
                          '你的答案：${_selectedOption ?? '未选择'}  |  正确答案：${q.referenceAnswer}',
                          style: TextStyle(
                            color: _selectedOption == q.referenceAnswer ? Colors.green : Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      if (isEssay) Text('参考答案：${q.referenceAnswer}'),
                      const SizedBox(height: 8),
                      Text('解析：${q.analysis}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _index < widget.questions.length - 1 ? _nextQuestion : null,
                child: const Text('下一题'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildChoiceOptions(ExamQuestion q) {
    final List<String> labels = <String>['A', 'B', 'C', 'D', 'E'];
    return List<Widget>.generate(q.options.length, (int i) {
      final String label = labels[i];
      final String value = label;
      return RadioListTile<String>(
        title: Text('$label. ${q.options[i]}'),
        value: value,
        groupValue: _selectedOption,
        onChanged: _submitted
            ? null
            : (String? selected) {
                setState(() {
                  _selectedOption = selected;
                });
              },
      );
    });
  }
}

