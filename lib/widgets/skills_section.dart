import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  final String? experience;
  final ValueChanged<String?> onExperienceChanged;

  final Map<String, bool> skills;
  final Function(String skill, bool value) toggleSkill;

  final TextEditingController bioCtrl;

  const SkillsSection({
    super.key,
    required this.experience,
    required this.onExperienceChanged,
    required this.skills,
    required this.toggleSkill,
    required this.bioCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          value: experience,
          items: [
            "مبتدئ",
            "متوسط",
            "متقدم",
            "خبير",
          ]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.badge),
            labelText: "Experience Level",
            border: OutlineInputBorder(),
          ),
          onChanged: onExperienceChanged,
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: Text("Select your skills:"),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skills.entries.map((e) {
            return ChoiceChip(
              label: Text(e.key),
              selected: e.value,
              onSelected: (value) => toggleSkill(e.key, value),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: bioCtrl,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "Bio / Description",
            border: OutlineInputBorder(),
          ),
        )
      ],
    );
  }
}
