import 'package:flutter/material.dart';

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  final _formKey = GlobalKey<FormState>();

  // Dữ liệu cho Checkbox (Sở thích)
  final Map<String, bool> _interests = {
    "Phim ảnh (Movies)": false,
    "Thể thao (Sports)": false,
    "Âm nhạc (Music)": false,
    "Du lịch (Travel)": false,
  };

  // Dữ liệu cho Radio (Mức độ hài lòng)
  String _satisfactionLevel = "Hài lòng (Satisfied)";

  // Biến kiểm tra lỗi Checkbox
  String? _checkboxError;

  // Hàm kiểm tra validate riêng cho Checkbox
  bool _validateCheckboxes() {
    bool hasSelection = _interests.values.any((isSelected) => isSelected);
    setState(() {
      _checkboxError = hasSelection ? null : "Bạn phải chọn ít nhất 1 sở thích";
    });
    return hasSelection;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Survey"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("SỞ THÍCH (INTERESTS)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),
              
              // Render danh sách Checkbox
              ..._interests.keys.map((String key) {
                return CheckboxListTile(
                  title: Text(key),
                  value: _interests[key],
                  onChanged: (bool? value) {
                    setState(() {
                      _interests[key] = value!;
                      _validateCheckboxes(); // Kiểm tra lỗi ngay khi chọn
                    });
                  },
                );
              }).toList(),

              // Hiển thị thông báo lỗi validate cho Checkbox
              if (_checkboxError != null)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Text(_checkboxError!, style: const TextStyle(color: Colors.red, fontSize: 12)),
                ),

              const SizedBox(height: 20),
              const Text("MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              
              // Render danh sách Radio
              ...["Hài lòng (Satisfied)", "Bình thường (Neutral)", "Chưa hài lòng (Unsatisfied)"].map((level) {
                return RadioListTile<String>(
                  title: Text(level),
                  value: level,
                  groupValue: _satisfactionLevel,
                  onChanged: (value) {
                    setState(() {
                      _satisfactionLevel = value!;
                    });
                  },
                );
              }).toList(),

              const SizedBox(height: 20),
              const Text("GHI CHÚ THÊM (ADDITIONAL NOTES)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),
              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "Ghi chú thêm...",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Chạy validate cả Form và Checkbox
                    bool isCheckboxValid = _validateCheckboxes();
                    if (_formKey.currentState!.validate() && isCheckboxValid) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Cảm ơn bạn đã gửi khảo sát!"))
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("Gửi Khảo Sát", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}