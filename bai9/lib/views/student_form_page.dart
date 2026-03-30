import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_form_field.dart';

class StudentFormPage extends StatefulWidget {
  const StudentFormPage({super.key});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isAccepted = false;
  bool _isFormValid = false;

  // Hàm kiểm tra trạng thái form để enable/disable nút Submit
  void _validateForm() {
    setState(() {
      _isFormValid = _formKey.currentState?.validate() ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng Ký Tài Khoản"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          onChanged: _validateForm, // Tự động check mỗi khi user nhập
          child: Column(
            children: [
              const Icon(Icons.account_circle, size: 80, color: Colors.blueGrey),
              const SizedBox(height: 20),
              
              CustomTextFormField(
                label: "Họ và tên",
                hint: "Nguyen Van A",
                validator: AppValidators.validateName,
              ),
              CustomTextFormField(
                label: "Email",
                hint: "example@domain.com",
                validator: AppValidators.validateEmail,
              ),
              CustomTextFormField(
                label: "Mật khẩu",
                hint: "********",
                isPassword: true,
                validator: AppValidators.validatePassword,
              ),

              CheckboxListTile(
                value: _isAccepted,
                onChanged: (val) {
                  setState(() {
                    _isAccepted = val ?? false;
                  });
                },
                title: const Text("Tôi đồng ý với các Điều khoản & Chính sách"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const SizedBox(height: 20),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_isFormValid && _isAccepted) 
                    ? () { ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Đăng ký thành công!"))); 
                      } 
                    : null, // Nút bị disable nếu chưa hợp lệ hoặc chưa check
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text("Đăng Ký", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}