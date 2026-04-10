import 'package:nebula_flutter_appkit/features/exam/domain/exam_question.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_subject.dart';

class MockExamRepository {
  const MockExamRepository();

  List<ExamQuestion> getQuestions(ExamSubject subject) {
    switch (subject) {
      case ExamSubject.xingce:
        return _xingceQuestions;
      case ExamSubject.shenlun:
        return _shenlunQuestions;
    }
  }
}

const List<ExamQuestion> _xingceQuestions = <ExamQuestion>[
  ExamQuestion(
    id: 'xc-2024-gd-1',
    subject: ExamSubject.xingce,
    type: QuestionType.singleChoice,
    province: '广东',
    year: 2024,
    stem: '某单位有甲乙丙三位员工，完成同一任务分别需 6、8、12 天。三人合作 2 天后，剩余任务由乙单独完成，还需几天？',
    options: <String>['2', '3', '4', '5'],
    referenceAnswer: 'B',
    analysis: '总效率=1/6+1/8+1/12=3/8。合作2天完成3/4，剩1/4。乙效率1/8，需(1/4)/(1/8)=2天。',
  ),
  ExamQuestion(
    id: 'xc-2023-zj-2',
    subject: ExamSubject.xingce,
    type: QuestionType.singleChoice,
    province: '浙江',
    year: 2023,
    stem: '下列词语中，没有错别字的一项是：',
    options: <String>['一愁莫展', '谈笑风声', '按部就班', '迫不急待'],
    referenceAnswer: 'C',
    analysis: 'A应为“一筹莫展”，B应为“谈笑风生”，D应为“迫不及待”。',
  ),
];

const List<ExamQuestion> _shenlunQuestions = <ExamQuestion>[
  ExamQuestion(
    id: 'sl-2024-js-1',
    subject: ExamSubject.shenlun,
    type: QuestionType.essay,
    province: '江苏',
    year: 2024,
    stem: '请结合“基层治理数字化转型”主题，撰写一篇 600-800 字短文，谈谈你对“技术与温度并重”的理解。',
    options: <String>[],
    referenceAnswer: '参考方向：1) 阐明数字化提升治理效率；2) 分析“唯技术论”风险；3) 提出以民生需求为导向的制度与服务优化路径。',
    analysis: '建议结构：提出观点 -> 问题分析 -> 对策建议 -> 总结升华。注意结合基层场景与可执行措施。',
  ),
  ExamQuestion(
    id: 'sl-2023-sc-2',
    subject: ExamSubject.shenlun,
    type: QuestionType.essay,
    province: '四川',
    year: 2023,
    stem: '围绕“青年返乡创业与乡村振兴”的给定材料，概括主要问题并提出三条可落地建议。',
    options: <String>[],
    referenceAnswer: '参考方向：问题可从融资、人才、市场渠道三方面概括；建议可从政策协同、平台赋能、品牌建设展开。',
    analysis: '作答时注意“问题-建议”一一对应，语言简明，尽量量化措施。',
  ),
];

