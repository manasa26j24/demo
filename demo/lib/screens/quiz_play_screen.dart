import 'package:material_ui/material_ui.dart';

import '../models/quiz_content.dart';
import '../services/quiz_score_store.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';

/// Interactive multiple-choice quiz player with instant answer feedback,
/// detailed post-completion answer explanations, and full/missed retry modes.
class QuizPlayScreen extends StatefulWidget {
  const QuizPlayScreen({
    super.key,
    required this.quiz,
  });

  final QuizTopic quiz;

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  late List<QuizQuestion> _activeQuestions;
  bool _isRetryMissedMode = false;
  bool _showIncorrectOnly = false;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _completed = false;
  final List<int?> _answers = [];

  static const _errorColor = Color(0xFFDC2626);
  static const _errorSoft = Color(0xFFFEF2F2);

  @override
  void initState() {
    super.initState();
    _activeQuestions = List<QuizQuestion>.of(widget.quiz.questions);
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _activeQuestions[_currentIndex];
    final isCorrect = index == question.correctIndex;

    setState(() {
      _selectedOption = index;
      _answers.add(index);
      if (isCorrect) {
        _score++;
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_currentIndex + 1 < _activeQuestions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      if (!_isRetryMissedMode) {
        await QuizScoreStore.instance.recordScore(widget.quiz.id, _score);
      }
      if (!mounted) return;
      setState(() {
        _completed = true;
      });
    }
  }

  void _retryFullQuiz() {
    setState(() {
      _activeQuestions = List<QuizQuestion>.of(widget.quiz.questions);
      _isRetryMissedMode = false;
      _showIncorrectOnly = false;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
      _answers.clear();
    });
  }

  void _retryMissedQuestions() {
    final missed = <QuizQuestion>[];
    for (var i = 0; i < _activeQuestions.length; i++) {
      final selected = i < _answers.length ? _answers[i] : null;
      if (selected != _activeQuestions[i].correctIndex) {
        missed.add(_activeQuestions[i]);
      }
    }
    if (missed.isEmpty) return;

    setState(() {
      _activeQuestions = missed;
      _isRetryMissedMode = true;
      _showIncorrectOnly = false;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
      _answers.clear();
    });
  }

  String _scoreMessage(int score, int total) {
    final ratio = total == 0 ? 0.0 : score / total;
    if (ratio == 1.0) return 'Perfect score! Every answer is spot on.';
    if (ratio >= 0.8) return 'Excellent! Review the feedback to aim for 100%.';
    if (ratio >= 0.6) return 'Good job! Check the missed answers and retry.';
    return 'Keep practicing! Read the explanations below and retry.';
  }

  @override
  Widget build(BuildContext context) {
    final total = _activeQuestions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isRetryMissedMode
              ? 'Retry Missed • ${widget.quiz.title}'
              : widget.quiz.title,
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(),
        ),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: _completed
              ? _buildSummary(context, total)
              : _buildQuestion(context, total),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context, int total) {
    final textTheme = Theme.of(context).textTheme;
    final question = _activeQuestions[_currentIndex];
    final answered = _selectedOption != null;
    final isCorrect = answered && _selectedOption == question.correctIndex;
    final isLast = _currentIndex + 1 == total;

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Question ${_currentIndex + 1} of $total',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.emeraldDark,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 4,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: AppRadii.pill,
                  border: Border.all(color: AppColors.emeraldLight),
                ),
                child: Text(
                  'Score: $_score',
                  maxLines: 1,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.emeraldDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: AppRadii.pill,
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / total,
              minHeight: 8,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.emerald,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Question card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                question.question,
                style: textTheme.titleLarge,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Multiple-choice options
          for (var i = 0; i < question.options.length; i++) ...[
            _OptionTile(
              label: question.options[i],
              isSelected: _selectedOption == i,
              isCorrectOption: i == question.correctIndex,
              showResult: answered,
              onTap: () => _selectOption(i),
              errorColor: _errorColor,
              errorSoft: _errorSoft,
            ),
            if (i < question.options.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],

          // Answer feedback banner
          if (answered) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: isCorrect ? AppColors.emeraldSoft : _errorSoft,
                borderRadius: AppRadii.card,
                border: Border.all(
                  color: isCorrect
                      ? AppColors.emeraldLight
                      : _errorColor.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded,
                    color: isCorrect ? AppColors.emerald : _errorColor,
                    size: 22,
                  ),
                  const SizedBox(width: AppSpacing.sm + 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCorrect ? 'Correct!' : 'Not quite right',
                          style: textTheme.labelLarge?.copyWith(
                            color: isCorrect
                                ? AppColors.emeraldDark
                                : _errorColor,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          question.explanation,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: _nextQuestion,
              icon: Icon(
                isLast
                    ? Icons.emoji_events_outlined
                    : Icons.arrow_forward_rounded,
                size: 18,
              ),
              label: Text(isLast ? 'See Final Score' : 'Next Question'),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context, int total) {
    final textTheme = Theme.of(context).textTheme;
    final incorrectCount = total - _score;
    final percent = total == 0 ? 0 : ((_score / total) * 100).round();

    final reviewIndices = <int>[];
    for (var i = 0; i < total; i++) {
      final selected = i < _answers.length ? _answers[i] : null;
      final isCorrect = selected == _activeQuestions[i].correctIndex;
      if (!_showIncorrectOnly || !isCorrect) {
        reviewIndices.add(i);
      }
    }

    return SingleChildScrollView(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Final score hero card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.emerald,
              borderRadius: AppRadii.card,
            ),
            child: Column(
              children: [
                Container(
                  width: 84,
                  height: 84,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$_score/$total',
                    style: textTheme.headlineMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Final Score: $percent%',
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _scoreMessage(_score, total),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.92),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Correct / Incorrect / Accuracy stat tiles
          Row(
            children: [
              Expanded(
                child: _ScoreStatCard(
                  label: 'Correct',
                  value: '$_score',
                  color: AppColors.emeraldDark,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _ScoreStatCard(
                  label: 'Incorrect',
                  value: '$incorrectCount',
                  color: incorrectCount > 0 ? _errorColor : AppColors.textMuted,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _ScoreStatCard(
                  label: 'Score',
                  value: '$percent%',
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Retry & Done actions
          if (incorrectCount > 0) ...[
            FilledButton.icon(
              onPressed: _retryMissedQuestions,
              icon: const Icon(Icons.replay_rounded, size: 18),
              label: Text(
                'Retry Incorrect ($incorrectCount)',
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          Row(
            children: [
              Expanded(
                child: incorrectCount > 0
                    ? OutlinedButton.icon(
                        onPressed: _retryFullQuiz,
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Retry Quiz'),
                      )
                    : FilledButton.icon(
                        onPressed: _retryFullQuiz,
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Retry Quiz'),
                      ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(
                    _isRetryMissedMode ? null : _score,
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Answer review header + filter chips
          Text('Answer Review', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          if (incorrectCount > 0) ...[
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                ChoiceChip(
                  label: Text('All ($total)'),
                  selected: !_showIncorrectOnly,
                  onSelected: (_) =>
                      setState(() => _showIncorrectOnly = false),
                ),
                ChoiceChip(
                  label: Text('Incorrect ($incorrectCount)'),
                  selected: _showIncorrectOnly,
                  onSelected: (_) =>
                      setState(() => _showIncorrectOnly = true),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 4),
          ],

          for (var i = 0; i < reviewIndices.length; i++) ...[
            _ReviewCard(
              index: reviewIndices[i],
              question: _activeQuestions[reviewIndices[i]],
              selectedIndex: reviewIndices[i] < _answers.length
                  ? _answers[reviewIndices[i]]
                  : null,
              errorColor: _errorColor,
              errorSoft: _errorSoft,
            ),
            if (i < reviewIndices.length - 1)
              const SizedBox(height: AppSpacing.sm + 4),
          ],
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}

class _ScoreStatCard extends StatelessWidget {
  const _ScoreStatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm + 4,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(color: color),
            ),
            const SizedBox(height: 2),
            Text(label, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isSelected,
    required this.isCorrectOption,
    required this.showResult,
    required this.onTap,
    required this.errorColor,
    required this.errorSoft,
  });

  final String label;
  final bool isSelected;
  final bool isCorrectOption;
  final bool showResult;
  final VoidCallback onTap;
  final Color errorColor;
  final Color errorSoft;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    var bgColor = AppColors.white;
    var borderColor = AppColors.border;
    IconData trailingIcon = Icons.circle_outlined;
    Color iconColor = AppColors.textMuted;

    if (showResult) {
      if (isCorrectOption) {
        bgColor = AppColors.emeraldSoft;
        borderColor = AppColors.emerald;
        trailingIcon = Icons.check_circle_rounded;
        iconColor = AppColors.emerald;
      } else if (isSelected) {
        bgColor = errorSoft;
        borderColor = errorColor;
        trailingIcon = Icons.cancel_rounded;
        iconColor = errorColor;
      }
    }

    return Material(
      color: bgColor,
      borderRadius: AppRadii.card,
      child: InkWell(
        borderRadius: AppRadii.card,
        onTap: showResult ? null : onTap,
        child: Container(
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            borderRadius: AppRadii.card,
            border: Border.all(
              color: borderColor,
              width: (showResult && (isCorrectOption || isSelected)) ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: (showResult && isCorrectOption)
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(trailingIcon, color: iconColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.errorColor,
    required this.errorSoft,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;
  final Color errorColor;
  final Color errorSoft;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isCorrect = selectedIndex == question.correctIndex;

    return Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded,
                  color: isCorrect ? AppColors.emerald : errorColor,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCorrect ? 'Correct' : 'Incorrect',
                        style: textTheme.bodySmall?.copyWith(
                          color: isCorrect
                              ? AppColors.emeraldDark
                              : errorColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Q${index + 1}. ${question.question}',
                        style: textTheme.labelLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            if (!isCorrect && selectedIndex != null) ...[
              Text(
                'Your answer: ${question.options[selectedIndex!]}',
                style: textTheme.bodySmall?.copyWith(
                  color: errorColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
            Text(
              'Correct answer: ${question.options[question.correctIndex]}',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.emeraldDark,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.sm + 2),
              decoration: BoxDecoration(
                color: isCorrect ? AppColors.surfaceSubtle : errorSoft,
                borderRadius: BorderRadius.circular(AppRadii.sm),
                border: Border.all(
                  color: isCorrect
                      ? AppColors.border
                      : errorColor.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                'Explanation: ${question.explanation}',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
