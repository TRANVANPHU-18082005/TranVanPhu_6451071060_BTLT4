import 'package:flutter/material.dart';
import 'dart:io'; // Dùng cho Mobile
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb; // Kiểm tra môi trường Web
import 'dart:typed_data'; // Dùng để xử lý dữ liệu ảnh Byte

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  
  // Biến lưu trữ dữ liệu ảnh
  String? _imagePath;      // Dùng cho Mobile (đường dẫn file)
  Uint8List? _webImage;    // Dùng cho Web (dữ liệu byte)
  
  String _gender = 'Female';
  final Color primaryDark = const Color(0xFF1A3939);
  final Color secondaryGold = const Color(0xFFC5A358);

  // Hàm chọn ảnh đại diện (Đã sửa để chạy được trên Web)
  Future<void> _pickAvatar() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true, // Quan trọng: Bắt buộc lấy dữ liệu byte cho Web
    );

    if (result != null) {
      setState(() {
        if (kIsWeb) {
          _webImage = result.files.first.bytes; // Lấy bytes cho Web
          _imagePath = result.files.first.name; // Gán tên để đánh dấu đã chọn
        } else {
          _imagePath = result.files.first.path; // Lấy path cho Mobile
        }
      });
    }
  }

  void _showConfirmDialog() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: primaryDark,
          title: const Text("Profile Update", style: TextStyle(color: Colors.white)),
          content: const Text("Xác nhận lưu thay đổi?", style: TextStyle(color: Colors.white70)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Đồng ý")),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Hủy", style: TextStyle(color: Colors.red))),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: primaryDark,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // --- PHẦN AVATAR (ĐÃ FIX LỖI KHÔNG NHẢY ẢNH) ---
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: _imagePath != null
                        ? (kIsWeb 
                            ? MemoryImage(_webImage!) as ImageProvider // Hiển thị trên Web
                            : FileImage(File(_imagePath!)))            // Hiển thị trên Mobile
                        : null,
                    child: _imagePath == null ? const Icon(Icons.person, size: 60) : null,
                  ),
                  Container(
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: IconButton(
                      icon: Icon(Icons.camera_alt, color: primaryDark),
                      onPressed: _pickAvatar,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              _buildTextField("Full Name", "Nguyen Lan Huong", Icons.person),
              const SizedBox(height: 15),
              _buildTextField("Bio", "Giới thiệu bản thân...", Icons.info, maxLines: 2),
              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: _gender,
                decoration: InputDecoration(
                  labelText: "Gender",
                  prefixIcon: const Icon(Icons.wc),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                items: ["Male", "Female", "Other"].map((g) => 
                  DropdownMenuItem(value: g, child: Text(g))
                ).toList(),
                onChanged: (val) => setState(() => _gender = val!),
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _showConfirmDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryDark,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("Submit", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, IconData icon, {int maxLines = 1}) {
    return TextFormField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      validator: (v) => (v == null || v.isEmpty) ? "Vui lòng nhập thông tin" : null,
    );
  }
}