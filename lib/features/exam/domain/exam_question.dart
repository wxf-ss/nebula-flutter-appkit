import 'package:nebula_flutter_appkit/features/exam/domain/exam_subject.dart';

enum QuestionType { singleChoice, essay }

class ExamQuestion {
  const ExamQuestion({
    required this.id,
    required this.subject,
    required this.type,
    required this.province,
    required this.year,
    required this.stem,
    required this.options,
    required this.referenceAnswer,
    required this.analysis,
  });

  final String id;
  final ExamSubject subject;
  final QuestionType type;
  final String province;
  final int year;
  final String stem;
  final List<String> options;
  final String referenceAnswer;
  final String analysis;
}

