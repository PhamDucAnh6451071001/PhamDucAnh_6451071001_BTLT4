import 'package:flutter/material.dart';

import '../models/form_data.dart';
import '../utils/validators.dart';
import '../widgets/section_title.dart';

class AdvancedFormView extends StatefulWidget {
  const AdvancedFormView({super.key});

  @override
  State<AdvancedFormView> createState() => _AdvancedFormViewState();
}

class _AdvancedFormViewState extends State<AdvancedFormView> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _dobFocus = FocusNode();

  final FormData _formData = FormData();
  bool _isSubmitting = false;
  bool _submitted = false;

  static const communicationOptions = ['Email', 'Phone', 'SMS'];
  static const genderOptions = ['Male', 'Female', 'Other'];
  static const countryOptions = ['Vietnam', 'United States', 'Japan', 'Korea'];
  static const skillOptions = ['Python', 'Dart', 'Project Management'];

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _dobFocus.dispose();
    super.dispose();
  }

  void _submitForm() async {
    final form = _formKey.currentState;
    if (form == null) {
      return;
    }
    if (!form.validate()) {
      return;
    }

    form.save();
    setState(() {
      _isSubmitting = true;
      _submitted = false;
    });

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
      _submitted = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form submitted successfully')),
    );
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _formData.reset();
    _fullNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _dobController.clear();
    setState(() {
      _submitted = false;
    });
  }

  void _doneName() {
    _nameFocus.unfocus();
    _formKey.currentState?.validate();
  }

  Future<void> _pickDate() async {
    final currentDate = DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _formData.dateOfBirth ?? currentDate,
      firstDate: DateTime(1900),
      lastDate: currentDate,
    );
    if (selectedDate != null) {
      setState(() {
        _formData.dateOfBirth = selectedDate;
        _dobController.text = formatDate(selectedDate);
      });
    }
  }

  void _chooseFile() {
    setState(() {
      _formData.cvFileName = 'CV_6451071001.pdf';
    });
  }

  Widget _buildSectionCard({required Widget child}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        title: const Text('Advanced Form'),
        actions: [
          IconButton(icon: const Icon(Icons.account_circle), onPressed: () {}),
        ],
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Text(
              'MSSV: 6451071001',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(text: 'Personal information'),
                _buildSectionCard(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _fullNameController,
                              focusNode: _nameFocus,
                              textInputAction: TextInputAction.done,
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                                hintText: 'Full Name',
                              ),
                              validator: validateName,
                              onSaved: (value) =>
                                  _formData.fullName = value?.trim() ?? '',
                              onFieldSubmitted: (_) => _doneName(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _doneName,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 14.0,
                              ),
                              child: Text('Done'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _emailController,
                              focusNode: _emailFocus,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                hintText: 'Email',
                              ),
                              validator: validateEmail,
                              onSaved: (value) =>
                                  _formData.email = value?.trim() ?? '',
                              onFieldSubmitted: (_) {
                                _phoneFocus.requestFocus();
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _phoneController,
                              focusNode: _phoneFocus,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Phone Number',
                                hintText: '1223 456 7890',
                              ),
                              validator: validatePhone,
                              onSaved: (value) =>
                                  _formData.phone = value?.trim() ?? '',
                              onFieldSubmitted: (_) {
                                _dobFocus.requestFocus();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SectionTitle(text: 'Preferred communication channels'),
                _buildSectionCard(
                  child: Column(
                    children: communicationOptions.map((option) {
                      return CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(option),
                        value: _formData.channels.contains(option),
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              _formData.channels.add(option);
                            } else {
                              _formData.channels.remove(option);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                const SectionTitle(text: 'Gender'),
                _buildSectionCard(
                  child: Column(
                    children: genderOptions.map((option) {
                      return RadioListTile<String>(
                        contentPadding: EdgeInsets.zero,
                        title: Text(option),
                        value: option,
                        groupValue: _formData.gender,
                        onChanged: (value) {
                          setState(() {
                            _formData.gender = value ?? '';
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                const SectionTitle(text: 'Country & experience'),
                _buildSectionCard(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: DropdownButtonFormField<String>(
                          value: _formData.country,
                          decoration: const InputDecoration(
                            labelText: 'Country',
                          ),
                          items: countryOptions
                              .map(
                                (country) => DropdownMenuItem(
                                  value: country,
                                  child: Text(country),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _formData.country = value ?? 'Vietnam';
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Experience (Years)'),
                            Slider(
                              value: _formData.experience.toDouble(),
                              min: 0,
                              max: 10,
                              divisions: 10,
                              label: '${_formData.experience}',
                              onChanged: (value) {
                                setState(() {
                                  _formData.experience = value.toInt();
                                });
                              },
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text('0'),
                                Text('5'),
                                Text('10'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SectionTitle(text: 'Date of Birth and CV'),
                _buildSectionCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _dobController,
                          focusNode: _dobFocus,
                          readOnly: true,
                          decoration: const InputDecoration(
                            labelText: 'Date of Birth',
                            suffixIcon: Icon(Icons.calendar_month),
                          ),
                          validator: (value) =>
                              validateRequired(value, 'Date of Birth'),
                          onTap: _pickDate,
                          onSaved: (_) {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _chooseFile,
                              icon: const Icon(Icons.upload_file),
                              label: const Text('Upload CV'),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _formData.cvFileName,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SectionTitle(text: 'Skills'),
                _buildSectionCard(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: skillOptions.map((skill) {
                      return SizedBox(
                        width: 160,
                        child: CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(skill),
                          value: _formData.skills.contains(skill),
                          onChanged: (value) {
                            setState(() {
                              if (value == true) {
                                _formData.skills.add(skill);
                              } else {
                                _formData.skills.remove(skill);
                              }
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _isSubmitting ? null : _resetForm,
                        child: const Text('Reset Form'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _submitForm,
                        child: _isSubmitting
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Submit'),
                      ),
                    ),
                  ],
                ),
                if (_submitted) ...[
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Form submitted successfully (mock)',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Center(
                  child: Text(
                    'MSSV: 6451071001',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
