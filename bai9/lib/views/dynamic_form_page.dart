import 'package:flutter/material.dart';

class DynamicFormPage extends StatefulWidget {
  const DynamicFormPage({super.key});

  @override
  State<DynamicFormPage> createState() => _DynamicFormPageState();
}

class _DynamicFormPageState extends State<DynamicFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Danh sách các controller để quản lý dữ liệu từng ô nhập
  final List<TextEditingController> _phoneControllers = [];

  @override
  void initState() {
    super.initState();
    // Khởi tạo sẵn một ô nhập mặc định khi vừa vào trang
    _addPhoneField();
  }

  // Hàm thêm một ô nhập mới vào danh sách
  void _addPhoneField() {
    setState(() {
      _phoneControllers.add(TextEditingController());
    });
  }

  // Hàm xóa ô nhập tại vị trí index
  void _removePhoneField(int index) {
    if (_phoneControllers.length > 1) {
      setState(() {
        _phoneControllers[index].dispose(); // Giải phóng bộ nhớ của controller
        _phoneControllers.removeAt(index);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Phải có ít nhất một số điện thoại")),
      );
    }
  }

  @override
  void dispose() {
    // Quan trọng: Phải dispose tất cả các controller để tránh rò rỉ bộ nhớ
    for (var controller in _phoneControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thêm Số Điện Thoại"),
        backgroundColor: const Color(0xFF327E88),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Thông tin liên hệ", 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF327E88)),
              ),
              const SizedBox(height: 10),

              // Dùng Expanded để ListView chiếm hết không gian còn lại
              Expanded(
                child: ListView.builder(
                  itemCount: _phoneControllers.length,
                  itemBuilder: (context, index) {
                    return _buildPhoneCard(index);
                  },
                ),
              ),

              const SizedBox(height: 15),

              // Nút thêm số điện thoại
              Center(
                child: ElevatedButton.icon(
                  onPressed: _addPhoneField,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("Thêm số điện thoại", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF327E88),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Nút Submit Tất Cả
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Thu thập toàn bộ text từ các controller
                      List<String> allPhones = _phoneControllers.map((c) => c.text).toList();
                      
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text("Dữ liệu đã nhập"),
                          content: Text("Danh sách: ${allPhones.join(', ')}"),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("OK"))
                          ],
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E838F),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("Xác nhận & Gửi tất cả", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget con hiển thị từng dòng số điện thoại
  Widget _buildPhoneCard(int index) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Số điện thoại ${index + 1}", 
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.blueGrey),
            ),
            Row(
              children: [
                const Icon(Icons.phone_android, color: Color(0xFF327E88)),
                const SizedBox(width: 15),
                Expanded(
                  child: TextFormField(
                    controller: _phoneControllers[index],
                    keyboardType: TextInputType.phone,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: const InputDecoration(
                      hintText: "Nhập số điện thoại...",
                      border: InputBorder.none,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return "Vui lòng nhập số";
                      if (value.length < 10) return "Tối thiểu 10 chữ số";
                      return null;
                    },
                  ),
                ),
                // Nút Xóa (Chỉ hiện khi có nhiều hơn 1 field)
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                  onPressed: () => _removePhoneField(index),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}