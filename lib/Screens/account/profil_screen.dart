import 'dart:io';
import 'package:eser/controller/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final SignController _signController = Get.find<SignController>();
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  File? _pickedImage;

  // Hata çözümü için Worker değişkenleri
  Worker? _nameWorker;
  Worker? _phoneWorker;

  @override
  void initState() {
    super.initState();
    // Başlangyç maglumatlar
    _nameController = TextEditingController(text: _signController.userName.value);
    _phoneController = TextEditingController(text: _signController.userPhone.value);
    _emailController = TextEditingController(text: _signController.userEmail.value);

    // Controller-daky maglumat üýtgände TextField-leri awtomatiki täzele
    // Bu dinleyicileri değişkenlere atıyoruz ki dispose anında durdurabilelim
    _nameWorker = ever(_signController.userName, (String name) {
      if (mounted) _nameController.text = name;
    });
    _phoneWorker = ever(_signController.userPhone, (String phone) {
      if (mounted) _phoneController.text = phone;
    });
  }

  @override
  void dispose() {
    // 1. Önce dinleyicileri durdur (Hatanın asıl çözümü burasıdır)
    _nameWorker?.dispose();
    _phoneWorker?.dispose();

    // 2. Sonra controller'ları imha et
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 40 // Firebase Storage üçin ölçegi kiçeltmek
    );
    if (image != null) {
      setState(() => _pickedImage = File(image.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('profile_title'.tr),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // --- PROFIL SURAT BÖLEGI ---
              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Obx(() {
                      final String imgUrl = _signController.userProfileImg.value;
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFCA8385), width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 65,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: _pickedImage != null
                              ? FileImage(_pickedImage!)
                              : (imgUrl.isNotEmpty
                              ? NetworkImage(imgUrl)
                              : const AssetImage('assets/profil.jfif')) as ImageProvider,
                        ),
                      );
                    }),
                    GestureDetector(
                      onTap: _pickImage,
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFFCA8385),
                        child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // --- TEXT FIELD-LER ---
              _buildEditField("full_name_label".tr, _nameController, Icons.person, isDark),
              const SizedBox(height: 20),
              _buildEditField("phone_number_label".tr, _phoneController, Icons.phone_android, isDark),
              const SizedBox(height: 20),
              _buildEditField("email_label".tr, _emailController, Icons.email, isDark, readOnly: true),

              const SizedBox(height: 50),

              // --- ÝATDA SAKLA DÜWMESI ---
              Obx(() => ElevatedButton(
                onPressed: _signController.isLoading.value ? null : _handleUpdate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCA8385),
                  foregroundColor: Colors.white,
                  fixedSize: Size(Get.width, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                ),
                child: _signController.isLoading.value
                    ? const SizedBox(
                  height: 20, width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : Text(
                  'save_changes'.tr,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleUpdate() async {
    if (_formKey.currentState!.validate()) {
      bool success = await _signController.updateProfile(
        _nameController.text.trim(),
        _phoneController.text.trim(),
        imageFile: _pickedImage,
      );

      if (success) {
        Get.back();
        Get.snackbar(
          "Şowluly",
          "Profil maglumatlaryňyz täzelendi",
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(15),
          borderRadius: 15,
          icon: const Icon(Icons.check_circle, color: Colors.white),
        );
      }
    }
  }

  Widget _buildEditField(String label, TextEditingController controller, IconData icon, bool isDark, {bool readOnly = false}) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      style: TextStyle(color: readOnly ? Colors.grey : (isDark ? Colors.white : Colors.black87)),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: const Color(0xFFCA8385)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        filled: readOnly,
        fillColor: readOnly ? (isDark ? Colors.white10 : Colors.grey.shade100) : Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFCA8385), width: 1.5),
        ),
      ),
      validator: (value) {
        if (!readOnly && (value == null || value.trim().isEmpty)) {
          return 'required_field'.tr;
        }
        return null;
      },
    );
  }
}