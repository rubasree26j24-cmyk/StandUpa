import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../data/scenarios_quiz_data.dart';
import '../../models/awareness_content.dart';
import '../../models/incident_record.dart';
import '../../providers/app_state.dart';

class ScenariosQuizScreen extends StatefulWidget {
  final AppState appState;

  const ScenariosQuizScreen({super.key, required this.appState});

  @override
  State<ScenariosQuizScreen> createState() => _ScenariosQuizScreenState();
}

class _ScenariosQuizScreenState extends State<ScenariosQuizScreen> {
  int _tabIndex = 0; // 0 = Scenarios, 1 = Quiz
  int _quizIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _quizFinished = false;

  void _selectAnswer(int optionIdx, QuizQuestion question) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = optionIdx;
      if (optionIdx == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_quizIndex < awarenessQuizQuestions.length - 1) {
      setState(() {
        _quizIndex++;
        _selectedOption = null;
      });
    } else {
      widget.appState.saveQuizScore(_score);
      setState(() => _quizFinished = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _quizIndex = 0;
      _score = 0;
      _selectedOption = null;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Real-Life Scenarios & Quiz')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(
                  value: 0,
                  label: Text('Scenarios'),
                  icon: Icon(Icons.auto_stories_rounded),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text('Quick Quiz'),
                  icon: Icon(Icons.quiz_rounded),
                ),
              ],
              selected: {_tabIndex},
              onSelectionChanged: (v) => setState(() => _tabIndex = v.first),
            ),
          ),
          Expanded(child: _tabIndex == 0 ? _buildScenarios() : _buildQuiz()),
        ],
      ),
    );
  }

  Widget _buildScenarios() {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final completed = widget.appState.completedScenarioIds;
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: realLifeScenarios.length,
          itemBuilder: (context, index) {
            final item = realLifeScenarios[index];
            final isDone = completed.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: item.bullyingType.color.withValues(
                                alpha: 0.12,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  item.bullyingType.icon,
                                  size: 14,
                                  color: item.bullyingType.color,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  item.bullyingType.label,
                                  style: TextStyle(
                                    color: item.bullyingType.color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          if (isDone)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: AppTheme.successGreen,
                              size: 20,
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.situation,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text(
                          'See Response & Reporting Prep Steps',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        onExpansionChanged: (open) {
                          if (open) {
                            widget.appState.markScenarioCompleted(item.id);
                          }
                        },
                        children: [_ScenarioDetailBlock(item: item)],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildQuiz() {
    final theme = Theme.of(context);
    if (_quizFinished) {
      final total = awarenessQuizQuestions.length;
      final passed = _score >= (total / 2).ceil();
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    passed ? Icons.emoji_events_rounded : Icons.school_rounded,
                    size: 56,
                    color: passed
                        ? AppTheme.successGreen
                        : AppTheme.primaryBlue,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Quiz Complete!',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your Score: $_score / $total',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    passed
                        ? 'Great job! You know how to recognize bullying, preserve proof, and prepare a safe report.'
                        : 'Good practice! Review the Scenarios and Bullying Awareness cards and try again anytime.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _restartQuiz,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retake Quiz'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final q = awarenessQuizQuestions[_quizIndex];
    final total = awarenessQuizQuestions.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_quizIndex + 1} of $total',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryBlue,
              ),
            ),
            Text(
              'Score: $_score',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: (_quizIndex + 1) / total,
          borderRadius: BorderRadius.circular(8),
          minHeight: 8,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  q.question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(q.options.length, (i) {
                  final answered = _selectedOption != null;
                  final isCorrect = i == q.correctIndex;
                  final isPicked = i == _selectedOption;

                  Color? borderColor;
                  Color? bgColor;
                  if (answered) {
                    if (isCorrect) {
                      borderColor = AppTheme.successGreen;
                      bgColor = AppTheme.successGreen.withValues(alpha: 0.12);
                    } else if (isPicked) {
                      borderColor = AppTheme.dangerRed;
                      bgColor = AppTheme.dangerRed.withValues(alpha: 0.12);
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _selectAnswer(i, q),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color:
                                borderColor ??
                                theme.colorScheme.outline.withValues(
                                  alpha: 0.35,
                                ),
                            width: (answered && (isCorrect || isPicked))
                                ? 1.6
                                : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                q.options[i],
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                            if (answered && isCorrect)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppTheme.successGreen,
                              ),
                            if (answered && isPicked && !isCorrect)
                              const Icon(
                                Icons.cancel_rounded,
                                color: AppTheme.dangerRed,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                if (_selectedOption != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      q.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _nextQuestion,
                      child: Text(
                        _quizIndex < total - 1
                            ? 'Next Question'
                            : 'View Results',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScenarioDetailBlock extends StatelessWidget {
  final ScenarioItem item;

  const _ScenarioDetailBlock({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Why This Is Harmful',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.dangerRed,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          item.whyHarmful,
          style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
        ),
        const SizedBox(height: 12),
        Text(
          'Appropriate Safe Actions',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryBlue,
          ),
        ),
        const SizedBox(height: 4),
        ...item.appropriateActions.map(
          (a) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              '• $a',
              style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Reporting Preparation Steps',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryPurple,
          ),
        ),
        const SizedBox(height: 4),
        ...item.reportingPrepSteps.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              '✓ $s',
              style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
            ),
          ),
        ),
        const SizedBox(height: 6),
      ],
    );
  }
}
