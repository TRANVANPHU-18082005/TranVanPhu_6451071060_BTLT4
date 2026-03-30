import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:file_picker/file_picker.dart';

class MasterFormPage extends StatefulWidget {
  const MasterFormPage({super.key});

  @override
  State<MasterFormPage> createState() => _MasterFormPageState();
}

class _MasterFormPageState extends State<MasterFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Trạng thái Form
  bool _isLoading = false;
  
  // Dữ liệu nhập liệu
  DateTime? _dob;
  String? _fileName;
  String _gender = 'Male';
  String _country = 'Vietnam';
  double _experience = 5.0;
  Map<String, bool> _channels = {"Email": false, "Phone": false, "SMS": false};
  Map<String, bool> _skills = {"Python": false, "Dart": false, "Project Management": false};

  // Hàm chọn ngày sinh
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 5, 12),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _dob = picked);
  }

  // Hàm chọn file CV
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) setState(() => _fileName = result.files.single.name);
  }

  // Hàm Reset Form
  void _resetForm() {
    _formKey.currentState?.reset();
    setState(() {
      _dob = null;
      _fileName = null;
      _gender = 'Male';
      _country = 'Vietnam';
      _experience = 5.0;
      _channels.updateAll((key, value) => false);
      _skills.updateAll((key, value) => false);
    });
  }

  // Hàm Submit giả lập loading
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      // Giả lập gửi dữ liệu lên server trong 2 giây
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Form submitted successfully (mock)")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Advanced Form"),
        backgroundColor: const Color(0xFF1A3939),
        actions: const [Icon(Icons.account_circle), SizedBox(width: 10)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row: Full Name & Email
              Row(
                children: [
                  Expanded(child: _buildTextField("Full Name", "Full Name", TextInputAction.next)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildTextField("Email", "Email", TextInputAction.next, isEmail: true)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField("Phone Number", "1223 456 7890", TextInputAction.done, isPhone: true)),
                ],
              ),

              const SizedBox(height: 20),
              const Text("Preferred Communication Channels", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: _channels.keys.map((key) => Expanded(
                  child: CheckboxListTile(
                    title: Text(key, style: const TextStyle(fontSize: 12)),
                    value: _channels[key],
                    onChanged: (val) => setState(() => _channels[key] = val!),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                )).toList(),
              ),

              const Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: ["Male", "Female", "other"].map((g) => Expanded(
                  child: RadioListTile(
                    title: Text(g, style: const TextStyle(fontSize: 12)),
                    value: g,
                    groupValue: _gender,
                    onChanged: (val) => setState(() => _gender = val.toString()),
                    contentPadding: EdgeInsets.zero,
                  ),
                )).toList(),
              ),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField(
                      value: _country,
                      decoration: const InputDecoration(labelText: "Country"),
                      items: ["Vietnam", "USA", "Japan"].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (val) => setState(() => _country = val.toString()),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        Text("Experience (Years): ${_experience.round()}"),
                        Slider(
                          value: _experience, min: 0, max: 10, divisions: 10,
                          onChanged: (val) => setState(() => _experience = val),
                        ),
                      ],
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: const InputDecoration(labelText: "Date of Birth"),
                        child: Text(_dob == null ? "Select Date" : DateFormat('dd / MM / yyyy').format(_dob!)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: _pickFile,
                      child: InputDecorator(
                        decoration: const InputDecoration(labelText: "Upload CV"),
                        child: Row(
                          children: [
                            Expanded(child: Text(_fileName ?? "CV_name.pdf", overflow: TextOverflow.ellipsis)),
                            const Icon(Icons.cloud_upload_outlined),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Text("Skills", style: TextStyle(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: _skills.keys.map((key) => SizedBox(
                  width: 150,
                  child: CheckboxListTile(
                    title: Text(key, style: const TextStyle(fontSize: 12)),
                    value: _skills[key],
                    onChanged: (val) => setState(() => _skills[key] = val!),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                )).toList(),
              ),

              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _resetForm,
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A3939)),
                      child: const Text("Reset Form", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[300]),
                      child: _isLoading 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text("Submitting...", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, TextInputAction action, {bool isEmail = false, bool isPhone = false}) {
    return TextFormField(
      textInputAction: action,
      keyboardType: isEmail ? TextInputType.emailAddress : (isPhone ? TextInputType.phone : TextInputType.text),
      decoration: InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder()),
      validator: (v) {
        if (v == null || v.isEmpty) return "Required field";
        if (isEmail && !v.contains("@")) return "Invalid email format";
        return null;
      },
    );
  }
}