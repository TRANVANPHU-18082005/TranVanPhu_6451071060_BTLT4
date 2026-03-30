import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../utils/validators.dart';

class UploadCVPage extends StatefulWidget {
  const UploadCVPage({super.key});

  @override
  State<UploadCVPage> createState() => _UploadCVPageState();
}

class _UploadCVPageState extends State<UploadCVPage> {
  final _formKey = GlobalKey<FormState>();
  
  String? _fileName; // Lưu tên file đã chọn
  bool _isConfirmed = false;
  String? _fileError; // Lưu lỗi nếu chưa chọn file

  // Hàm xử lý chọn file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      setState(() {
        _fileName = result.files.single.name;
        _fileError = null; // Xóa lỗi khi đã chọn file
      });
    }
  }

  void _submitForm() {
    // Validate đồng thời: Form, Checkbox xác nhận và File
    bool isFileValid = _fileName != null;
    
    setState(() {
      _fileError = isFileValid ? null : "Vui lòng upload CV của bạn!";
    });

    if (_formKey.currentState!.validate() && isFileValid && _isConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Hồ sơ đã được gửi đi!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 5: Form upload hồ sơ"),
        backgroundColor: const Color(0xFF1A3939),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Họ và tên", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Nguyen Lan Huong",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Vui lòng nhập tên" : null,
              ),
              const SizedBox(height: 20),

              const Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "lanhuong.nguyen@example.com",
                  border: OutlineInputBorder(),
                ),
                validator: AppValidators.validateEmail, // Dùng lại validator cũ của bạn
              ),
              const SizedBox(height: 20),

              const Text("File Picker", style: TextStyle(fontWeight: FontWeight.bold)),
              const Text("CV (Định dạng: PDF, DOCX)", style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 8),

              // Widget hiển thị File Picker giống trong ảnh
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: _fileError != null ? Colors.red : Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: _pickFile,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                      child: const Text("Chọn Tệp CV", style: TextStyle(color: Colors.black)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _fileName ?? "Chưa chọn tệp",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: _fileName != null ? Colors.red : Colors.grey),
                      ),
                    ),
                    if (_fileName != null) const Icon(Icons.picture_as_pdf, color: Colors.red),
                  ],
                ),
              ),
              if (_fileError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8, left: 4),
                  child: Text(_fileError!, style: const TextStyle(color: Colors.red, fontSize: 12)),
                ),

              const SizedBox(height: 20),

              CheckboxListTile(
                value: _isConfirmed,
                onChanged: (val) => setState(() => _isConfirmed = val!),
                title: const Text("Tôi xác nhận thông tin là chính xác."),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[300],
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("Nộp Hồ Sơ", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}