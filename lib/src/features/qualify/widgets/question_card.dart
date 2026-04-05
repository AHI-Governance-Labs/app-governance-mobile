import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.step,
    required this.question,
    required this.options,
    required this.selectedValue,
    required this.onSelected,
  });

  final String step;
  final String question;
  final List<String> options;
  final String selectedValue;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(step, style: textTheme.labelLarge),
            const SizedBox(height: 8),
            Text(question, style: textTheme.titleLarge),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: options
                  .map(
                    (option) => ChoiceChip(
                      label: Text(option),
                      selected: selectedValue == option,
                      onSelected: (_) => onSelected(option),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}