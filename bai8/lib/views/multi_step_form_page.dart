import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show File;
import 'dart:typed_data';

class MultiStepFormPage extends StatefulWidget {
  const MultiStepFormPage({super.key});

  @override
  State<MultiStepFormPage> createState() => _MultiStepFormPageState();
}

class _MultiStepFormPageState extends State<MultiStepFormPage> {
  int _currentStep = 0;
  
  // Dữ liệu Form
  String? _imagePath;      // Lưu path cho Mobile
  Uint8List? _webImage;    // Lưu bytes cho Web
  double _satisfaction = 50;
  bool _isNotificationAgreed = false;

  // Key cho từng bước để validate
  final List<GlobalKey<FormState>> _formKeys = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
  ];

  // Hàm chọn ảnh đại diện (Xử lý cho cả Web/Mobile)
  Future<void> _pickAvatar() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true, // Bắt buộc để lấy bytes trên Web
    );

    if (result != null) {
      setState(() {
        if (kIsWeb) {
          _webImage = result.files.first.bytes;
          _imagePath = result.files.first.name; // Đánh dấu đã chọn ảnh
        } else {
          _imagePath = result.files.first.path;
        }
      });
    }
  }

  void _onStepContinue() {
    if (_formKeys[_currentStep].currentState!.validate()) {
      if (_currentStep < 2) {
        setState(() => _currentStep += 1);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Hồ sơ đã được cập nhật thành công!")),
        );
      }
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Profile"),
        backgroundColor: const Color(0xFF3F3D56),
        centerTitle: true,
      ),
      body: Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Colors.blueAccent),
        ),
        child: Stepper(
          type: StepperType.horizontal,
          currentStep: _currentStep,
          onStepContinue: _onStepContinue,
          onStepCancel: _onStepCancel,
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: details.onStepContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: Text(_currentStep == 2 ? "Finish" : "Continue to Next Step"),
                    ),
                  ),
                  if (_currentStep > 0) ...[
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: details.onStepCancel,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text("Back"),
                    ),
                  ]
                ],
              ),
            );
          },
          steps: [
            // STEP 1: Personal Information
            Step(
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              isActive: _currentStep >= 0,
              title: const Text("Personal"),
              content: Form(
                key: _formKeys[0],
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickAvatar,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: _imagePath != null
                            ? (kIsWeb ? MemoryImage(_webImage!) : FileImage(File(_imagePath!)) as ImageProvider)
                            : null,
                        child: _imagePath == null ? const Icon(Icons.camera_alt, size: 30) : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField("Full Name", "Nguyen Lan Huong"),
                    _buildTextField("Email Address", "lanhuong@example.com"),
                    _buildTextField("Phone Number", "0912345678"),
                  ],
                ),
              ),
            ),
            // STEP 2: Preferences
            Step(
              state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              isActive: _currentStep >= 1,
              title: const Text("Preferences"),
              content: Form(
                key: _formKeys[1],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Mức độ hài lòng dịch vụ", style: TextStyle(fontWeight: FontWeight.bold)),
                    Slider(
                      value: _satisfaction,
                      min: 0, max: 100,
                      divisions: 10,
                      label: _satisfaction.round().toString(),
                      onChanged: (val) => setState(() => _satisfaction = val),
                    ),
                    CheckboxListTile(
                      title: const Text("Nhận thông báo ưu đãi"),
                      value: _isNotificationAgreed,
                      onChanged: (val) => setState(() => _isNotificationAgreed = val!),
                      controlAffinity: ListTileControlAffinity.leading,
                    )
                  ],
                ),
              ),
            ),
            // STEP 3: Confirmation
            Step(
              isActive: _currentStep >= 2,
              title: const Text("Confirm"),
              content: Form(
                key: _formKeys[2],
                child: const Column(
                  children: [
                    Icon(Icons.verified_user, size: 70, color: Colors.green),
                    SizedBox(height: 10),
                    Text("Vui lòng xác nhận thông tin trước khi hoàn tất.", textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (v) => (v == null || v.isEmpty) ? "Bắt buộc" : null,
      ),
    );
  }
}