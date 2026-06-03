import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/question.dart';

class McqWidget extends StatefulWidget {
  final Question question;
  final void Function(bool correct) onAnswer;

  const McqWidget({super.key, required this.question, required this.onAnswer});

  @override
  State<McqWidget> createState() => _McqWidgetState();
}

class _McqWidgetState extends State<McqWidget> {
  int? _selected;
  bool _submitted = false;

  void _submit() {
    if (_selected == null) return;
    setState(() => _submitted = true);
    final correct = _selected == widget.question.correctOption;
    widget.onAnswer(correct);
  }

  Color? _chipColor(int i, ColorScheme cs) {
    if (!_submitted) return null;
    if (i == widget.question.correctOption) return AppColors.correct.withAlpha(40);
    if (i == _selected) return AppColors.incorrect.withAlpha(40);
    return null;
  }

  Color? _borderColor(int i, ColorScheme cs) {
    if (!_submitted) return i == _selected ? cs.primary : null;
    if (i == widget.question.correctOption) return AppColors.correct;
    if (i == _selected) return AppColors.incorrect;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...List.generate(widget.question.options.length, (i) {
          return GestureDetector(
            onTap: _submitted ? null : () => setState(() => _selected = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _chipColor(i, cs) ?? cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _borderColor(i, cs) ?? cs.outlineVariant,
                  width: i == _selected ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(widget.question.options[i], style: tt.bodyMedium)),
                  if (_submitted && i == widget.question.correctOption)
                    const Icon(Icons.check_circle, color: AppColors.correct, size: 18),
                  if (_submitted && i == _selected && i != widget.question.correctOption)
                    const Icon(Icons.cancel, color: AppColors.incorrect, size: 18),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: (!_submitted && _selected != null) ? _submit : null,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
