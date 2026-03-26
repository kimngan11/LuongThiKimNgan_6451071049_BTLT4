import 'package:flutter/material.dart';

class PersonalInfoForm extends StatefulWidget {
  const PersonalInfoForm({super.key});

  @override
  State<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends State<PersonalInfoForm> {
  String? _gender = 'Nam';
  String _maritalStatus = 'Kết hôn';
  double _income = 15.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN-6451071049',
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: const Color(0xFF2D5053),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Họ và tên"),
            const TextField(
              decoration: InputDecoration(hintText: "Nhập tên của bạn"),
            ),
            const SizedBox(height: 20),

            _buildLabel("Tuổi"),
            const TextField(
              decoration: InputDecoration(
                hintText: "Nhập tuổi của bạn",
                errorText: "Tuổi phải > 0",
                errorStyle: TextStyle(color: Colors.red),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            _buildLabel("Giới tính"),
            DropdownButton<String>(
              value: _gender,
              isExpanded: true,
              items: <String>['Nam', 'Nữ', 'Khác'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (val) => setState(() => _gender = val),
            ),
            const SizedBox(height: 20),

            _buildLabel("Tình trạng hôn nhân"),
            _buildRadioTile("Độc thân"),
            _buildRadioTile("Kết hôn"),
            _buildRadioTile("Ly hôn"),
            const SizedBox(height: 20),

            _buildLabel("Mức thu nhập"),
            Center(
              child: Text(
                "Mức: ${_income.round()} tr VND",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Slider(
              value: _income,
              min: 0,
              max: 30,
              divisions: 30,
              activeColor: const Color(0xFF2D5053),
              onChanged: (val) => setState(() => _income = val),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("0\ntr VND"),
                  Text("10\ntr VND"),
                  Text("20\ntr VND"),
                  Text("30\ntr VND"),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF2D5053),
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }

  Widget _buildLabel(String text) => Text(
    text,
    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  );

  Widget _buildRadioTile(String val) {
    return RadioListTile<String>(
      title: Text(val),
      value: val,
      groupValue: _maritalStatus,
      contentPadding: EdgeInsets.zero,
      onChanged: (value) => setState(() => _maritalStatus = value!),
    );
  }
}
