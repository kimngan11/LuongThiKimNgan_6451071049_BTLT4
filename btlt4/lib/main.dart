import 'package:flutter/material.dart';
// Lưu ý: Kiểm tra chính xác tên package của bạn ở dòng này
import 'package:btlt4/views/bai1_register_form.dart';
import 'package:btlt4/views/bai2_personal_info_form.dart';
import 'package:btlt4/views/bai3_survey_form.dart';
import 'package:btlt4/views/bai4_booking_form.dart';
import 'package:btlt4/views/bai5_upload_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // Dùng theme màu teal cho đồng bộ với các bài tập trước
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true, // Bật Material 3 để giao diện hiện đại hơn
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  // Hàm helper để tạo nút bấm nhanh hơn
  Widget _buildMenuButton(
    BuildContext context,
    String label,
    Widget destination,
  ) {
    return Container(
      width: 250, // Cố định chiều rộng để các nút bằng nhau
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DANH SÁCH BÀI TẬP"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          // Thêm cái này để nếu nhiều bài quá không bị tràn màn hình
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FlutterLogo(size: 60),
              const SizedBox(height: 30),
              _buildMenuButton(
                context,
                "Bài 1: Đăng ký tài khoản",
                const RegisterForm(),
              ),
              _buildMenuButton(
                context,
                "Bài 2: Thông tin cá nhân",
                const PersonalInfoForm(),
              ),
              _buildMenuButton(
                context,
                "Bài 3: Khảo sát (Survey)",
                const SurveyForm(),
              ),
              _buildMenuButton(
                context,
                "Bài 4: Đặt lịch hẹn",
                const BookingForm(),
              ),
              _buildMenuButton(
                context,
                "Bài 5: Upload hồ sơ",
                const UploadForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
