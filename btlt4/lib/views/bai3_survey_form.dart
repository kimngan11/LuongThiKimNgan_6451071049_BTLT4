import 'package:flutter/material.dart';

class SurveyForm extends StatefulWidget {
  const SurveyForm({super.key});

  @override
  State<SurveyForm> createState() => _SurveyFormState();
}

class _SurveyFormState extends State<SurveyForm> {
  // Dữ liệu cho Sở thích (Checkbox)
  final Map<String, bool> _interests = {
    'Phim ảnh (Movies)': true,
    'Thể thao (Sports)': true,
    'Âm nhạc (Music)': true,
    'Du lịch (Travel)': true,
  };

  final Map<String, IconData> _interestIcons = {
    'Phim ảnh (Movies)': Icons.movie,
    'Thể thao (Sports)': Icons.sports_basketball,
    'Âm nhạc (Music)': Icons.music_note,
    'Du lịch (Travel)': Icons.travel_explore,
  };

  // Dữ liệu cho Mức độ hài lòng (Radio)
  String? _satisfaction = 'Hài lòng (Satisfied)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey-6451071049'),
        backgroundColor: const Color(0xFF4A90E2), // Màu xanh dương của Survey
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("SỞ THÍCH (INTERESTS)"),
            ..._interests.keys.map((String key) {
              return CheckboxListTile(
                title: Text(key),
                secondary: Icon(_interestIcons[key]),
                value: _interests[key],
                onChanged: (bool? value) {
                  setState(() => _interests[key] = value!);
                },
              );
            }).toList(),

            _buildSectionTitle("MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)"),
            _buildRadioTile("Hài lòng (Satisfied)", Icons.sentiment_satisfied),
            _buildRadioTile("Bình thường (Neutral)", Icons.sentiment_neutral),
            _buildRadioTile(
              "Chưa hài lòng (Unsatisfied)",
              Icons.sentiment_dissatisfied,
            ),

            // Banner thông báo lỗi (Validate)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 15),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade100),
              ),
              child: const Row(
                children: [
                  Icon(Icons.error, color: Colors.red),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Validate",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Bạn phải chọn ít nhất 1 sở thích",
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            _buildSectionTitle("GHI CHÚ THÊM (ADDITIONAL NOTES)"),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Ghi chú thêm...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  "Gửi Khảo Sát",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildRadioTile(String title, IconData icon) {
    return RadioListTile<String>(
      title: Text(title),
      secondary: Icon(icon),
      value: title,
      groupValue: _satisfaction,
      onChanged: (value) => setState(() => _satisfaction = value),
    );
  }
}
