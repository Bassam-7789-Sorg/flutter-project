import 'package:flutter/material.dart';

class DemographicsSection extends StatelessWidget {
  final String? gender;
  final String? country;
  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<String?> onCountryChanged;

  const DemographicsSection({
    super.key,
    required this.gender,
    required this.country,
    required this.onGenderChanged,
    required this.onCountryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          value: gender,
          items: ["ذكر", "أنثى", "آخر"]
              .map((g) => DropdownMenuItem(value: g, child: Text(g)))
              .toList(),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.transgender),
            labelText: "Select your gender",
            border: OutlineInputBorder(),
          ),
          onChanged: onGenderChanged,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: country,
          items: ["اليمن", "السعودية", "مصر", "الإمارات", "أخرى"]
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.place),
            labelText: "Select your country",
            border: OutlineInputBorder(),
          ),
          onChanged: onCountryChanged,
        ),
      ],
    );
  }
}
