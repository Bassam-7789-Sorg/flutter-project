import 'package:flutter/material.dart';

class PreferencesSection extends StatelessWidget {
  final bool subscribe;
  final bool agree;

  final ValueChanged<bool> onSubscribeChanged;
  final ValueChanged<bool> onAgreeChanged;

  const PreferencesSection({
    super.key,
    required this.subscribe,
    required this.agree,
    required this.onSubscribeChanged,
    required this.onAgreeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          value: subscribe,
          onChanged: onSubscribeChanged,
          title: const Text("Subscribe to Newsletter"),
          subtitle: const Text("Receive updates and promotions"),
        ),
        CheckboxListTile(
          value: agree,
          onChanged: (bool? value) {
            onAgreeChanged(value ?? false); // تحويل القيمة للنوع الصحيح
          },
          title: const Text("I agree to the Terms and Conditions"),
          subtitle: const Text("You must agree to proceed"),
        )
      ],
    );
  }
}
