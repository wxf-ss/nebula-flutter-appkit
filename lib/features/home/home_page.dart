import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/core/config/build_info.dart';
import 'package:nebula_flutter_appkit/core/utils/dev_logger.dart';
import 'package:nebula_flutter_appkit/features/debug_tools/dev_tools_page.dart';
import 'package:nebula_flutter_appkit/features/exam/domain/exam_subject.dart';
import 'package:nebula_flutter_appkit/features/exam/ui/exam_subject_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.env});

  final AppEnv env;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late final AnimationController _motion;

  @override
  void initState() {
    super.initState();
    _motion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..repeat(reverse: true);
    DevLogger.log('Home page initialized env=${widget.env.name}');
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool showDevEntry = kDebugMode || widget.env.enableDevTools;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.env.appName),
        backgroundColor: const Color(0xFFF4F8FF),
        foregroundColor: const Color(0xFF1D2942),
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF4F8FF),
      body: AnimatedBuilder(
        animation: _motion,
        builder: (BuildContext context, Widget? child) {
          final double p = _motion.value;
          return Stack(
            children: <Widget>[
              Positioned(
                top: -120 + (p * 20),
                left: -110,
                child: const _Blob(
                  size: 260,
                  colors: <Color>[Color(0x44FF91B1), Color(0x00FF91B1)],
                ),
              ),
              Positioned(
                top: 120 - (p * 16),
                right: -90,
                child: const _Blob(
                  size: 240,
                  colors: <Color>[Color(0x445CA0FF), Color(0x005CA0FF)],
                ),
              ),
              Positioned(
                bottom: -100 + (p * 14),
                left: 24,
                child: const _Blob(
                  size: 220,
                  colors: <Color>[Color(0x3345D8CF), Color(0x0045D8CF)],
                ),
              ),
              SafeArea(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                  children: <Widget>[
                    _Entrance(
                      delayMs: 40,
                      child: Text(
                        '公考题库',
                        style: GoogleFonts.notoSansSc(
                          color: const Color(0xFF16223D),
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _Entrance(
                      delayMs: 90,
                      child: Text(
                        '亮一点，快一点，稳一点',
                        style: GoogleFonts.notoSansSc(
                          color: const Color(0xFF667691),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _Entrance(
                      delayMs: 150,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[Color(0xB8FFFFFF), Color(0xA8EEF4FF)],
                          ),
                          border: Border.all(color: const Color(0x99FFFFFF)),
                        ),
                        child: Row(
                          children: <Widget>[
                            _PulseDot(progress: p),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '今日建议：先做行测限时 20 分钟，再做申论要点复盘 10 分钟。',
                                style: GoogleFonts.notoSansSc(
                                  color: const Color(0xFF475777),
                                  fontSize: 13.5,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _Entrance(
                      delayMs: 210,
                      child: _SubjectTile(
                        progress: p,
                        phase: 0.0,
                        subject: ExamSubject.xingce,
                        title: '行测',
                        subtitle: '判断推理 · 资料分析 · 数量关系',
                        icon: Icons.analytics_outlined,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _Entrance(
                      delayMs: 260,
                      child: _SubjectTile(
                        progress: p,
                        phase: math.pi / 2,
                        subject: ExamSubject.shenlun,
                        title: '申论',
                        subtitle: '概括归纳 · 综合分析 · 申发论述',
                        icon: Icons.edit_note_outlined,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _Entrance(
                      delayMs: 320,
                      child: _QuickStart(
                        progress: p,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<ExamSubjectPage>(
                              builder: (_) => const ExamSubjectPage(subject: ExamSubject.xingce),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    _Entrance(
                      delayMs: 360,
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 2),
                        childrenPadding: const EdgeInsets.fromLTRB(2, 0, 2, 8),
                        iconColor: const Color(0xFF5C6E8E),
                        collapsedIconColor: const Color(0xFF5C6E8E),
                        title: Text(
                          '工程信息',
                          style: GoogleFonts.notoSansSc(
                            color: const Color(0xFF394865),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        children: <Widget>[
                          _MetaLine(label: 'Environment', value: widget.env.name),
                          _MetaLine(label: 'API', value: widget.env.apiBaseUrl),
                          _MetaLine(label: 'Version', value: BuildInfo.appVersion),
                          _MetaLine(label: 'Build Time', value: BuildInfo.buildTime),
                          _MetaLine(label: 'Git SHA', value: BuildInfo.gitSha),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: showDevEntry
          ? FloatingActionButton.extended(
              onPressed: () {
                DevLogger.log('Open dev tools panel');
                Navigator.of(context).push(
                  MaterialPageRoute<DevToolsPage>(builder: (_) => DevToolsPage(env: widget.env)),
                );
              },
              backgroundColor: const Color(0xFF2E6CF6),
              foregroundColor: Colors.white,
              label: const Text('DEV'),
              icon: const Icon(Icons.build_circle_outlined),
            )
          : null,
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: colors),
        ),
      ),
    );
  }
}

class _PulseDot extends StatelessWidget {
  const _PulseDot({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final double scale = 0.9 + 0.18 * (math.sin(progress * math.pi * 2) + 1) / 2;
    return Transform.scale(
      scale: scale,
      child: Container(
        width: 12,
        height: 12,
        decoration: const BoxDecoration(
          color: Color(0xFF3D84FF),
          shape: BoxShape.circle,
          boxShadow: <BoxShadow>[BoxShadow(color: Color(0x553D84FF), blurRadius: 8)],
        ),
      ),
    );
  }
}

class _SubjectTile extends StatelessWidget {
  const _SubjectTile({
    required this.progress,
    required this.phase,
    required this.subject,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final double progress;
  final double phase;
  final ExamSubject subject;
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final double y = math.sin(progress * math.pi * 2 + phase) * 2.6;
    return Transform.translate(
      offset: Offset(0, y),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          splashColor: const Color(0x103D84FF),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<ExamSubjectPage>(builder: (_) => ExamSubjectPage(subject: subject)),
            );
          },
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5ECF8)),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Color(0x0D24436F), blurRadius: 16, offset: Offset(0, 8)),
              ],
            ),
            child: Row(
              children: <Widget>[
                Icon(icon, color: const Color(0xFF36558A), size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: GoogleFonts.notoSansSc(
                          color: const Color(0xFF16223D),
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: GoogleFonts.notoSansSc(
                          color: const Color(0xFF73829F),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Color(0xFF8A97AE)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickStart extends StatelessWidget {
  const _QuickStart({
    required this.progress,
    required this.onTap,
  });

  final double progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double dx = 0.3 + (math.sin(progress * math.pi * 2) * 0.35);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Ink(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment(dx, 1),
              colors: const <Color>[Color(0xFF4E8BFF), Color(0xFF2F6AF2)],
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x334E8BFF), blurRadius: 14, offset: Offset(0, 8)),
            ],
          ),
          child: Center(
            child: Text(
              '开始今日练习',
              style: GoogleFonts.notoSansSc(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 92,
            child: Text(
              '$label:',
              style: GoogleFonts.notoSansSc(
                color: const Color(0xFF8A95AB),
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.notoSansSc(
                color: const Color(0xFF4A556D),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Entrance extends StatelessWidget {
  const _Entrance({required this.child, required this.delayMs});

  final Widget child;
  final int delayMs;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + delayMs),
      curve: Curves.easeOutCubic,
      builder: (BuildContext context, double value, Widget? child) {
        return Opacity(
          opacity: value.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 16),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

