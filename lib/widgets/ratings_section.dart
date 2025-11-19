import 'package:flutter/material.dart';

class RatingsSection extends StatelessWidget {
  final double satisfaction;
  final ValueChanged<double> onSatisfactionChanged;

  final double progress;
  final ValueChanged<double> onProgressChanged;

  final RangeValues budgetRange;
  final ValueChanged<RangeValues> onBudgetChanged;

  const RatingsSection({
    super.key,
    required this.satisfaction,
    required this.onSatisfactionChanged,
    required this.progress,
    required this.onProgressChanged,
    required this.budgetRange,
    required this.onBudgetChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
        Slider(
          value: satisfaction,
          min: 1,
          max: 5,
          divisions: 4,
          onChanged: onSatisfactionChanged,
        ),
        Text("Progress Level: ${(progress * 100).toInt()}%"),
        Slider(
          value: progress,
          min: 0,
          max: 1,
          onChanged: onProgressChanged,
        ),
        Text(
          "Budget Range: \$${budgetRange.start.toInt()} - \$${budgetRange.end.toInt()}",
        ),
        RangeSlider(
          values: budgetRange,
          min: 0,
          max: 200,
          divisions: 20,
          onChanged: onBudgetChanged,
        ),
      ],
    );
  }
}
