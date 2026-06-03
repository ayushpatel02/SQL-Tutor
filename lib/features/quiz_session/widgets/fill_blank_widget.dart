import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/question.dart';

class FillBlankWidget extends StatefulWidget {
  final Question question;
  final void Function(bool correct) onAnswer;

  const FillBlankWidget({super.key, required this.question, required this.onAnswer});

  @override
  State<FillBlankWidget> createState() => _FillBlankWidgetState();
}

class _FillBlankWidgetState extends State<FillBlankWidget> {
  late List<TextEditingController> _controllers;
  bool _submitted = false;
  late List<bool> _results;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.question.blanks.length,
      (_) => TextEditingController(),
    );
    _results = List.filled(widget.question.blanks.length, false);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  bool _checkBlank(int i) {
    final input = _controllers[i].text.trim().toUpperCase();
    // blanks[i] may contain comma-separated accepted answers
    final accepted = widget.question.blanks[i]
        .split(',')
        .map((s) => s.trim().toUpperCase())
        .toList();
    return accepted.contains(input);
  }

  void _submit() {
    setState(() {
      _submitted = true;
      for (int i = 0; i < widget.question.blanks.length; i++) {
        _results[i] = _checkBlank(i);
      }
    });
    final allCorrect = _results.every((r) => r);
    widget.onAnswer(allCorrect);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final monoStyle = GoogleFonts.jetBrainsMono(fontSize: 13, height: 1.6);

    // Split prompt by ____ to render inline text fields
    final parts = widget.question.prompt.split('____');
    int blankIdx = 0;

    final List<Widget> promptWidgets = [];
    for (int i = 0; i < parts.length; i++) {
      // Render the text part
      if (parts[i].isNotEmpty) {
        promptWidgets.add(
          Text(parts[i], style: monoStyle),
        );
      }
      // Render a blank field (except after the last part)
      if (i < parts.length - 1 && blankIdx < _controllers.length) {
        final idx = blankIdx;
        final ctrl = _controllers[idx];
        final result = _submitted ? _results[idx] : null;
        promptWidgets.add(
          Container(
            constraints: const BoxConstraints(minWidth: 60, maxWidth: 120),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: TextField(
              controller: ctrl,
              enabled: !_submitted,
              style: monoStyle.copyWith(
                color: result == null
                    ? null
                    : result
                        ? AppColors.correct
                        : AppColors.incorrect,
              ),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: cs.primary, width: 2),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: cs.primary, width: 2),
                ),
                disabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: result == true ? AppColors.correct : AppColors.incorrect,
                    width: 2,
                  ),
                ),
                suffixIcon: result == null
                    ? null
                    : Icon(
                        result ? Icons.check_circle : Icons.cancel,
                        color: result ? AppColors.correct : AppColors.incorrect,
                        size: 16,
                      ),
              ),
              textCapitalization: TextCapitalization.characters,
              onChanged: (_) => setState(() {}),
            ),
          ),
        );
        blankIdx++;
      }
    }

    final allFilled = _controllers.every((c) => c.text.trim().isNotEmpty);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: promptWidgets,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: (!_submitted && allFilled) ? _submit : null,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
