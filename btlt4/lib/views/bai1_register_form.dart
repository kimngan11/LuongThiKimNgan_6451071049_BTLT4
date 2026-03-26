import 'package:flutter/material.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers để theo dõi giá trị nhập vào thực tế
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  bool _obscureText = true;
  bool _agreeToTerms = false;
  bool _isFormValid = false;

  // Hàm kiểm tra tính hợp lệ của toàn bộ Form để enable nút Submit
  void _validateForm() {
    setState(() {
      // Form hợp lệ khi: Tất cả validator trả về null VÀ đã tích checkbox
      _isFormValid =
          (_formKey.currentState?.validate() ?? false) && _agreeToTerms;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Đăng Ký Tài Khoản-6451071049',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2D5053),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          onChanged:
              _validateForm, // Tự động check mỗi khi có thay đổi trong form
          child: Column(
            children: [
              // Header: Icon Account & Đăng nhập
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 80),
                  const Column(
                    children: [
                      Icon(
                        Icons.account_circle,
                        size: 80,
                        color: Color(0xFF2D5053),
                      ),
                      Text(
                        'Account Circle',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Đã có tài khoản?',
                        style: TextStyle(fontSize: 12),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(50, 30),
                        ),
                        child: const Text(
                          'Đăng nhập',
                          style: TextStyle(
                            color: Color(0xFF2D5053),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Trường Họ và tên
              _buildInputField(
                controller: _nameController,
                label: 'Họ và tên',
                hint: 'Nguyen Van A',
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Vui lòng nhập họ và tên'
                    : null,
              ),
              const SizedBox(height: 20),

              // Trường Email
              _buildInputField(
                controller: _emailController,
                label: 'Email',
                hint: 'example@domain.com',
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Vui lòng nhập email';
                  final emailRegex = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );
                  if (!emailRegex.hasMatch(value)) return 'Email không hợp lệ';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Trường Mật khẩu (Viền xanh theo mẫu)
              TextFormField(
                controller: _passController,
                obscureText: _obscureText,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  labelStyle: const TextStyle(color: Colors.green),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.green, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.green, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () =>
                        setState(() => _obscureText = !_obscureText),
                  ),
                ),
                validator: (value) => (value == null || value.length < 6)
                    ? 'Mật khẩu phải từ 6 ký tự'
                    : null,
              ),
              const SizedBox(height: 10),

              // Checkbox Điều khoản
              Row(
                children: [
                  Checkbox(
                    value: _agreeToTerms,
                    activeColor: const Color(0xFF2D5053),
                    onChanged: (value) {
                      setState(() => _agreeToTerms = value!);
                      _validateForm();
                    },
                  ),
                  const Expanded(
                    child: Text('Tôi đồng ý với các Điều khoản & Chính sách'),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Nút Đăng Ký
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isFormValid
                      ? () {
                          // Xử lý logic đăng ký thành công
                        }
                      : null, // Disable khi form chưa hợp lệ
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF3B57B),
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Đăng Ký',
                    style: TextStyle(
                      fontSize: 18,
                      color: _isFormValid ? Colors.white : Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper để build các ô nhập có dấu tick xanh khi hợp lệ
  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      autovalidateMode:
          AutovalidateMode.onUserInteraction, // Check ngay khi người dùng gõ
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: Colors.brown),
        // Logic hiển thị icon check xanh: ô không trống và validator không trả về lỗi
        suffixIcon:
            (controller.text.isNotEmpty && validator(controller.text) == null)
            ? const Icon(Icons.check, color: Colors.green)
            : null,
        errorStyle: const TextStyle(
          color: Colors.brown,
        ), // Màu lỗi nâu đỏ theo hình mẫu
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.brown),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.brown, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.brown),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.brown, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
