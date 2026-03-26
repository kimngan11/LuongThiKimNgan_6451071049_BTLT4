import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadForm extends StatefulWidget {
  const UploadForm({super.key});

  @override
  State<UploadForm> createState() => _UploadFormState();
}

class _UploadFormState extends State<UploadForm> {
  final _formKey = GlobalKey<FormState>();
  String? _fileName;
  bool _isConfirmed = false;
  bool _showFileError = false;

  // Hàm chọn file CV
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        _fileName = result.files.single.name;
        _showFileError = false; // Xóa lỗi nếu đã chọn file
      });
    }
  }

  void _submitForm() {
    setState(() {
      _showFileError = _fileName == null;
    });

    if (_formKey.currentState!.validate() && !_showFileError && _isConfirmed) {
      // Xử lý logic nộp hồ sơ ở đây
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hồ sơ đã được gửi thành công!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Form upload hồ sơ-6451071049'),
        backgroundColor: const Color(0xFF2D5053),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [
              _buildLabel("Họ và tên"),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Nguyen Lan Huong",
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val!.isEmpty ? "Vui lòng nhập tên" : null,
              ),
              const SizedBox(height: 20),

              _buildLabel("Email"),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "lanhuong.nguyen@example.com",
                  labelText: "Hint Email",
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val!.contains('@') ? null : "Email không hợp lệ",
              ),
              const SizedBox(height: 20),

              _buildLabel("File Picker"),
              const Text(
                "CV (Định dạng: PDF, DOCX)",
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 8),

              // Khu vực chọn file
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _showFileError ? Colors.red : Colors.brown.shade200,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: _pickFile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                      ),
                      child: const Text(
                        "Chọn Tệp CV",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (_fileName != null)
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(
                              Icons.picture_as_pdf,
                              color: Colors.red,
                              size: 20,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                _fileName!,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (_showFileError)
                const Padding(
                  padding: EdgeInsets.only(top: 8, left: 12),
                  child: Text(
                    "Vui lòng upload CV của bạn!",
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 20),

              // Checkbox xác nhận
              Row(
                children: [
                  Checkbox(
                    value: _isConfirmed,
                    onChanged: (val) => setState(() => _isConfirmed = val!),
                  ),
                  const Expanded(
                    child: Text("Tôi xác nhận thông tin là chính xác."),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Nút Nộp Hồ Sơ
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF3B57B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Nộp Hồ Sơ",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
      ),
    );
  }
}
