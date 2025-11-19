import 'package:flutter/material.dart';
import '../widgets/section_title.dart';
import '../widgets/personal_info_section.dart';
import '../widgets/demographics_section.dart';
import '../widgets/datetime_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/ratings_section.dart';
import '../widgets/preferences_section.dart';

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});

  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _ageCtrl = TextEditingController();
  final TextEditingController _bioCtrl = TextEditingController();

  String? _gender;
  String? _country;
  String? _experience;

  DateTime? _birthDate;
  TimeOfDay? _preferredTime;

  final Map<String, bool> _skills = {
    'Flutter': true,
    'Dart': true,
    'Firebase': false,
    'API Integration': false,
    'State Management': false,
    'UI/UX Design': false,
    'Testing': false,
  };

  double _satisfaction = 3.0;
  double _progress = 0.5;
  RangeValues _budgetRange = const RangeValues(20, 80);

  bool _subscribe = false;
  bool _agree = false;

  void _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20),
      firstDate: DateTime(1950),
      lastDate: now,
    );
    if (date != null) {
      setState(() => _birthDate = date);
    }
  }

  void _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (time != null) {
      setState(() => _preferredTime = time);
    }
  }

  void _submitForm() {
    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("يجب الموافقة على الشروط للمتابعة")),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("تم الإرسال"),
          content: Text("تم إرسال النموذج بنجاح!"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
      ),
      body: Form(
        key: _formKey,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionTitle("Personal Information"),
                PersonalInfoSection(
                  nameCtrl: _nameCtrl,
                  emailCtrl: _emailCtrl,
                  passwordCtrl: _passwordCtrl,
                  phoneCtrl: _phoneCtrl,
                  ageCtrl: _ageCtrl,
                ),

                const SectionTitle("Demographics"),
                DemographicsSection(
                  gender: _gender,
                  country: _country,
                  onGenderChanged: (v) => setState(() => _gender = v),
                  onCountryChanged: (v) => setState(() => _country = v),
                ),

                const SectionTitle("Date & Time"),
                DateTimeSection(
                  birthDate: _birthDate,
                  preferredTime: _preferredTime,
                  pickDate: _pickDate,
                  pickTime: _pickTime,
                ),

                const SectionTitle("Skills & Experience"),
                SkillsSection(
                  experience: _experience,
                  onExperienceChanged: (v) => setState(() => _experience = v),
                  skills: _skills,
                  toggleSkill: (k, v) => setState(() => _skills[k] = v),
                  bioCtrl: _bioCtrl,
                ),

                const SectionTitle("Ratings & Preferences"),
                RatingsSection(
                  satisfaction: _satisfaction,
                  onSatisfactionChanged: (v) => setState(() => _satisfaction = v),
                  progress: _progress,
                  onProgressChanged: (v) => setState(() => _progress = v),
                  budgetRange: _budgetRange,
                  onBudgetChanged: (v) => setState(() => _budgetRange = v),
                ),

                const SectionTitle("Preferences"),
                PreferencesSection(
                  subscribe: _subscribe,
                  agree: _agree,
                  onSubscribeChanged: (v) => setState(() => _subscribe = v),
                  onAgreeChanged: (v) => setState(() => _agree = v),
                ),

                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text("Submit Form"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
