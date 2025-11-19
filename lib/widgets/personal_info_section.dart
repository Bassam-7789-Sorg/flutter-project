import 'package:flutter/material.dart';

class PersonalInfoSection extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController passwordCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController ageCtrl;

  const PersonalInfoSection({
    super.key,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.passwordCtrl,
    required this.phoneCtrl,
    required this.ageCtrl,
  });

  InputDecoration _dec(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: nameCtrl,
          decoration: _dec("Full Name *", Icons.person),
          validator: (v) => v!.isEmpty ? "Required" : null,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: emailCtrl,
          decoration: _dec("Email Address *", Icons.email),
          validator: (v) {
            if (v!.isEmpty) return "Required";
            if (!v.contains("@")) return "Invalid email";
            return null;
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: passwordCtrl,
          obscureText: true,
          decoration: _dec("Password *", Icons.lock),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: phoneCtrl,
          decoration: _dec("Phone Number", Icons.phone),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: ageCtrl,
          decoration: _dec("Age", Icons.cake),
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}
