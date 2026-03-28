import 'package:flutter/material.dart';
import '../models/personal_info.dart';
import '../utils/validators.dart';
import '../widget/field_section.dart';

class PersonalFormView extends StatefulWidget {
  const PersonalFormView({super.key});

  @override
  State<PersonalFormView> createState() => _PersonalFormViewState();
}

class _PersonalFormViewState extends State<PersonalFormView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  Gender _selectedGender = Gender.male;
  MaritalStatus _selectedStatus = MaritalStatus.single;
  double _income = 15;
  String _summary = '';

  void _saveForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final info = PersonalInfo(
        name: _nameController.text.trim(),
        age: int.parse(_ageController.text.trim()),
        gender: _selectedGender,
        status: _selectedStatus,
        income: _income,
      );
      setState(() {
        _summary =
            'Tên: ${info.name}\nTuổi: ${info.age}\nGiới tính: ${info.genderLabel}\nTình trạng: ${info.statusLabel}\nThu nhập: ${info.income.round()} tr VND';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lưu thông tin thành công!')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORM THÔNG TIN CÁ NHÂN'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MSSV: 6451071001',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FieldSection(
                    title: 'Họ và tên',
                    child: TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: 'Nhập tên của bạn',
                        border: OutlineInputBorder(),
                      ),
                      validator: validateName,
                    ),
                  ),
                  FieldSection(
                    title: 'Tuổi',
                    child: TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: 'Nhập tuổi của bạn',
                        border: OutlineInputBorder(),
                      ),
                      validator: validateAge,
                    ),
                  ),
                  FieldSection(
                    title: 'Giới tính',
                    child: DropdownButtonFormField<Gender>(
                      value: _selectedGender,
                      items: const [
                        DropdownMenuItem(
                          value: Gender.male,
                          child: Text('Nam'),
                        ),
                        DropdownMenuItem(
                          value: Gender.female,
                          child: Text('Nữ'),
                        ),
                        DropdownMenuItem(
                          value: Gender.other,
                          child: Text('Khác'),
                        ),
                      ],
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedGender = value);
                        }
                      },
                    ),
                  ),
                  FieldSection(
                    title: 'Tình trạng hôn nhân',
                    child: Column(
                      children: [
                        RadioListTile<MaritalStatus>(
                          title: const Text('Độc thân'),
                          value: MaritalStatus.single,
                          groupValue: _selectedStatus,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedStatus = value);
                            }
                          },
                        ),
                        RadioListTile<MaritalStatus>(
                          title: const Text('Kết hôn'),
                          value: MaritalStatus.married,
                          groupValue: _selectedStatus,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedStatus = value);
                            }
                          },
                        ),
                        RadioListTile<MaritalStatus>(
                          title: const Text('Ly hôn'),
                          value: MaritalStatus.divorced,
                          groupValue: _selectedStatus,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedStatus = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  FieldSection(
                    title: 'Mức thu nhập',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mức: ${_income.round()} tr VND'),
                        Slider(
                          value: _income,
                          min: 0,
                          max: 20,
                          divisions: 20,
                          label: '${_income.round()} tr',
                          onChanged: (value) {
                            setState(() {
                              _income = value;
                            });
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('0 tr VND'),
                              Text('10 tr VND'),
                              Text('20 tr VND'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Lưu thông tin'),
                    onPressed: _saveForm,
                  ),
                  if (_summary.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const Text(
                      'Tóm tắt thông tin',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(_summary),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
