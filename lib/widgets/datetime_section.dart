import 'package:flutter/material.dart';

class DateTimeSection extends StatelessWidget {
  final DateTime? birthDate;
  final TimeOfDay? preferredTime;
  final VoidCallback pickDate;
  final VoidCallback pickTime;

  const DateTimeSection({
    super.key,
    required this.birthDate,
    required this.preferredTime,
    required this.pickDate,
    required this.pickTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.calendar_month),
            label: Text(birthDate != null
                ? birthDate!.toLocal().toString().split(" ")[0]
                : "Birth Date"),
            onPressed: pickDate,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.access_time),
            label: Text(preferredTime != null
                ? preferredTime!.format(context)
                : "Preferred Time"),
            onPressed: pickTime,
          ),
        ),
      ],
    );
  }
}
