import 'package:flutter/material.dart';
import '../utils/validators.dart';

class AdvancedRegisterPage extends StatefulWidget {
  const AdvancedRegisterPage({super.key});

  @override
  State<AdvancedRegisterPage> createState() => _AdvancedRegisterPageState();
}

class _AdvancedRegisterPageState extends State<AdvancedRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controller để lấy giá trị mật khẩu so sánh với confirm password
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  bool _showPass = false;
  bool _showConfirmPass = false;

  @override
  void dispose() {
    _passController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Đăng ký Tài khoản Nâng cao", style: TextStyle(fontSize: 16)),
        backgroundColor: const Color(0xFF1A3939),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          // Bật chế độ validate ngay khi user tương tác
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Đăng ký Tài khoản", 
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),

              // Họ tên
              TextFormField(
                decoration: const InputDecoration(labelText: "Họ tên"),
                validator: (v) => v!.isEmpty ? "Vui lòng nhập họ tên" : null,
              ),
              const SizedBox(height: 15),

              // Email
              TextFormField(
                decoration: const InputDecoration(labelText: "Email"),
                keyboardType: TextInputType.emailAddress,
                validator: AppValidators.validateEmail,
              ),
              const SizedBox(height: 15),

              // Mật khẩu
              TextFormField(
                controller: _passController,
                obscureText: !_showPass,
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  suffixIcon: IconButton(
                    icon: Icon(_showPass ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _showPass = !_showPass),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.length < 6) return "Mật khẩu quá ngắn";
                  // Thêm logic check độ mạnh yếu như ảnh mẫu
                  if (!v.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                    return "Hơi yếu, hãy thêm ký tự đặc biệt";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Xác nhận mật khẩu
              TextFormField(
                controller: _confirmPassController,
                obscureText: !_showConfirmPass,
                decoration: InputDecoration(
                  labelText: "Xác nhận mật khẩu",
                  suffixIcon: IconButton(
                    icon: Icon(_showConfirmPass ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _showConfirmPass = !_showConfirmPass),
                  ),
                  // Đổi màu border/label nếu chưa khớp (tùy chỉnh thêm nếu muốn giống ảnh)
                  errorStyle: const TextStyle(color: Colors.redAccent),
                ),
                validator: (v) {
                  if (v != _passController.text) {
                    return "Mật khẩu xác nhận chưa khớp";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 40),

              // Nút Đăng ký
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print("Đăng ký thành công!");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF608282),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                  child: const Text("Đăng ký", style: TextStyle(color: Colors.white70)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}