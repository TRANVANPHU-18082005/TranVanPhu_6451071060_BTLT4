import 'package:flutter/material.dart';
import '../utils/validators.dart';

class PersonalInfoPage extends StatefulWidget {
  const PersonalInfoPage({super.key});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Các biến lưu trữ giá trị input
  String _gender = 'Nam';
  String _maritalStatus = 'Độc thân';
  double _income = 15.0; // Mức thu nhập mặc định (triệu VND)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FORM THÔNG TIN CÁ NHÂN"),
        backgroundColor: const Color(0xFF1A3939), // Màu xanh đậm như ảnh
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Nhập Họ và Tên
              const Text("Họ và tên", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                decoration: const InputDecoration(hintText: "Nhập tên của bạn"),
                validator: (val) => val!.isEmpty ? "Vui lòng nhập tên" : null,
              ),
              const SizedBox(height: 20),

              // 2. Nhập Tuổi
              const Text("Tuổi", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                decoration: const InputDecoration(hintText: "Nhập tuổi của bạn"),
                keyboardType: TextInputType.number,
                validator: AppValidators.validateAge,
              ),
              const SizedBox(height: 20),

              // 3. Dropdown Giới tính
              const Text("Giới tính", style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: _gender,
                items: ["Nam", "Nữ", "Khác"].map((label) => 
                  DropdownMenuItem(value: label, child: Text(label))
                ).toList(),
                onChanged: (val) => setState(() => _gender = val!),
              ),
              const SizedBox(height: 20),

              // 4. Radio Tình trạng hôn nhân
              const Text("Tình trạng hôn nhân", style: TextStyle(fontWeight: FontWeight.bold)),
              Column(
                children: ["Độc thân", "Kết hôn", "Ly hôn"].map((status) => 
                  RadioListTile<String>(
                    title: Text(status),
                    value: status,
                    groupValue: _maritalStatus,
                    onChanged: (val) => setState(() => _maritalStatus = val!),
                    contentPadding: EdgeInsets.zero,
                  )
                ).toList(),
              ),
              const SizedBox(height: 10),

              // 5. Slider Mức thu nhập
              Text("Mức thu nhập: ${_income.toInt()} tr VND", 
                style: const TextStyle(fontWeight: FontWeight.bold)),
              Slider(
                value: _income,
                min: 0,
                max: 30,
                divisions: 30,
                label: "${_income.toInt()} tr VND",
                onChanged: (val) => setState(() => _income = val),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("0 tr VND"), Text("10 tr VND"), Text("20 tr VND"), Text("30 tr VND")],
              ),
            ],
          ),
        ),
      ),
      // Floating Action Button để lưu/submit
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1A3939),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Thông tin đã được lưu!"))
            );
          }
        },
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}