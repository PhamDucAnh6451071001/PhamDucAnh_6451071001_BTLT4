import 'package:flutter/material.dart';
import '../models/interest_option.dart';
import '../models/satisfaction_level.dart';
import '../utils/validators.dart';
import '../widget/interest_checkbox.dart';

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  final _noteController = TextEditingController();
  final List<InterestOption> _interests = [
    InterestOption(title: 'Phim ảnh', subtitle: 'Movies', icon: Icons.movie),
    InterestOption(
      title: 'Thể thao',
      subtitle: 'Sports',
      icon: Icons.sports_soccer,
    ),
    InterestOption(title: 'Âm nhạc', subtitle: 'Music', icon: Icons.music_note),
    InterestOption(title: 'Du lịch', subtitle: 'Travel', icon: Icons.flight),
  ];
  SatisfactionLevel? _selectedLevel = SatisfactionLevel.satisfied;
  String? _errorText;

  void _submitSurvey() {
    final hasInterest = hasAtLeastOneInterest(_interests);
    setState(() {
      _errorText = hasInterest ? null : 'Bạn phải chọn ít nhất 1 sở thích';
    });

    if (!hasInterest) {
      return;
    }

    final selectedInterests = _interests
        .where((option) => option.selected)
        .map((option) => option.title)
        .join(', ');
    final selectedSatisfaction = _selectedLevel?.title ?? 'Chưa chọn';
    final notes = _noteController.text.trim();

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Kết quả khảo sát'),
          content: Text(
            'Sở thích: $selectedInterests\n'
            'Mức độ hài lòng: $selectedSatisfaction\n'
            'Ghi chú: ${notes.isEmpty ? 'Không có' : notes}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Survey - MSSV: 6451071001')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'SỞ THÍCH (INTERESTS)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              child: Column(
                children: _interests.map((interest) {
                  return InterestCheckbox(
                    interest: interest,
                    onChanged: (checked) {
                      setState(() {
                        interest.selected = checked ?? false;
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorText ?? '',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            const Text(
              'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              child: Column(
                children: SatisfactionLevel.values.map((level) {
                  return RadioListTile<SatisfactionLevel>(
                    value: level,
                    groupValue: _selectedLevel,
                    onChanged: (value) {
                      setState(() {
                        _selectedLevel = value;
                      });
                    },
                    title: Text(level.title),
                    subtitle: Text(level.subtitle),
                    secondary: Icon(level.icon),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'GHI CHÚ THÊM (ADDITIONAL NOTES)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                hintText: 'Ghi chú thêm...',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submitSurvey,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              child: const Text('Gửi Khảo Sát'),
            ),
            const SizedBox(height: 12),
            const Text(
              'MSSV: 6451071001',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
