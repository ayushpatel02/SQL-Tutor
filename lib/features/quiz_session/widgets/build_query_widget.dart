import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/question.dart';

class BuildQueryWidget extends StatefulWidget {
  final Question question;
  final void Function(bool correct) onAnswer;

  const BuildQueryWidget({super.key, required this.question, required this.onAnswer});

  @override
  State<BuildQueryWidget> createState() => _BuildQueryWidgetState();
}

class _BuildQueryWidgetState extends State<BuildQueryWidget> {
  late List<String> _ordered;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _ordered = List.from(widget.question.clauses)..shuffle();
  }

  void _submit() {
    final answer = _ordered.join(' ');
    final correct = answer.trim() == widget.question.correctOrder.trim();
    setState(() => _submitted = true);
    widget.onAnswer(correct);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final monoStyle = GoogleFonts.jetBrainsMono(fontSize: 13);

    // Build the expected clause order from correctOrder string
    final correctOrder = widget.question.clauses
        .where((c) => widget.question.correctOrder.contains(c))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Drag clauses into the correct order:',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.outline),
        ),
        const SizedBox(height: 12),
        ReorderableListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          onReorderItem: _submitted
              ? null
              : (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) newIndex--;
                    final item = _ordered.removeAt(oldIndex);
                    _ordered.insert(newIndex, item);
                  });
                },
          children: List.generate(_ordered.length, (i) {
            final clause = _ordered[i];
            Color? bgColor;
            if (_submitted) {
              final isCorrect = i < correctOrder.length && _ordered[i] == correctOrder[i];
              bgColor = isCorrect
                  ? AppColors.correct.withAlpha(30)
                  : AppColors.incorrect.withAlpha(30);
            }
            return Container(
              key: ValueKey(clause + i.toString()),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: bgColor ?? cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Row(
                children: [
                  if (!_submitted)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Icon(Icons.drag_handle, color: cs.outline, size: 18),
                    ),
                  Expanded(child: Text(clause, style: monoStyle)),
                  if (_submitted) ...[
                    const SizedBox(width: 8),
                    Builder(builder: (_) {
                      final isCorrect = bgColor == AppColors.correct.withAlpha(30);
                      return Icon(
                        isCorrect ? Icons.check_circle : Icons.cancel,
                        color: isCorrect ? AppColors.correct : AppColors.incorrect,
                        size: 16,
                      );
                    }),
                  ],
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: _submitted ? null : _submit,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
