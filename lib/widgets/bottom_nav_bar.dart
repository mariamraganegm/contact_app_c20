import 'dart:io';
import 'package:contact_app_c20/core/utils/app_animations.dart';
import 'package:contact_app_c20/core/utils/app_colors.dart';
import 'package:contact_app_c20/core/utils/validator.dart';
import 'package:contact_app_c20/widgets/bar_text_fields.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import '../core/utils/contact.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  File? _image;
  String name = '';
  String email = '';
  String phone = '';

  Future<void> _pickImage() async {
    final ImagePicker imagePicker = ImagePicker();
    final XFile? pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: AppColors.lightGold),
                        ),
                        child: _image != null ? ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.file(_image!, fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                                ),
                              ) : LottieBuilder.asset(AppAnimations.imagePicker),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.isEmpty ? "User Name" : name,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.lightGold),
                      ),
                      const Divider(color: AppColors.lightGold),
                      Text(
                        email.isEmpty ? "example@email.com" : email,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.lightGold),
                      ),
                      const Divider(color: AppColors.lightGold),
                      Text(
                        phone.isEmpty ? "+2000000000" : phone,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.lightGold),
                      ),
                      const Divider(color: AppColors.lightGold),
                    ],
                  ),
                ),
              ],
            ),
            Form(
              key: _formKey,
              child: Column(
                spacing: 16,
                children: [
                  BarTextFields(
                    controller: nameController,
                    hintText: "Enter User Name",
                    keyboardType: TextInputType.name,
                    validator: AppValidator.nameValidator,
                    onChanged: (v) {
                      setState(() {
                        name = v;
                      });
                    },
                  ),
                  BarTextFields(
                    controller: emailController,
                    hintText: "Enter User Email",
                    keyboardType: TextInputType.emailAddress,
                    validator: AppValidator.emailValidator,
                    onChanged: (v) {
                      setState(() {
                        email = v;
                      });
                    },
                  ),
                  BarTextFields(
                    controller: phoneController,
                    hintText: "Enter User Phone",
                    keyboardType: TextInputType.phone,
                    validator: AppValidator.phoneValidator,
                    onChanged: (v) {
                      setState(() {
                        phone = v;
                      });
                    },
                  ),
                  SizedBox(
                    width: double.infinity,
                    //enter user
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final newContact = Contact(
                            name: nameController.text.trim(),
                            email: emailController.text.trim(),
                            phone: phoneController.text.trim(),
                            image: _image,
                          );
                          Navigator.pop(context, newContact);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lightGold,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Enter User",
                        style: TextStyle(
                          color: AppColors.darkBlue,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}