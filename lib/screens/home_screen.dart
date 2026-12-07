import 'package:contact_app_c20/core/utils/app_animations.dart';
import 'package:contact_app_c20/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/contact.dart';
import '../widgets/app_bar.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> contacts = [];
  bool _isBottomSheetOpen = false;

  void _openBottomSheet() async {
    setState(() {
      _isBottomSheetOpen = true;
    });
    final newContact = await showModalBottomSheet<Contact>(
      backgroundColor: AppColors.darkBlue,
      isScrollControlled: true,
      context: context,
      builder: (context) => const BottomNavBar(),
    );
    if (mounted) {
      setState(() {
        _isBottomSheetOpen = false;
        if (newContact != null) {
          contacts.add(newContact);
        }
      });
    }
  }

  Widget _buildContactCard(Contact contact, int index) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: contact.image != null ? Image.file(contact.image!, fit: BoxFit.cover,
                          ) : LottieBuilder.asset(
                            AppAnimations.imagePicker,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.lightGold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      contact.name,
                      style: const TextStyle(
                        color: AppColors.darkBlue,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.exclude,
                        width: 14,
                        height: 14,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            contact.email,
                            style: const TextStyle(
                              color: AppColors.darkBlue,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.phoneCall,
                        width: 14,
                        height: 14,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            contact.phone,
                            style: const TextStyle(
                              color: AppColors.darkBlue,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          contacts.removeAt(index);
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      icon: SvgPicture.asset(
                        AppAssets.delete,
                        width: 14,
                        height: 14,
                      ),
                      label: const Text(
                        "Delete",
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.darkBlue,
        appBar: const Appbar(),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Stack(
            children: [
              contacts.isEmpty ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LottieBuilder.asset(
                            AppAnimations.emptyList,
                            animate: !_isBottomSheetOpen,
                          ),
                          const Text(
                            "There is No Contacts Added Here",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: AppColors.lightGold,
                            ),
                          ),
                        ],
                      ),
                    ): GridView.builder(
                      itemCount: contacts.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.60,
                      ),
                      itemBuilder: (context, index) {
                        return _buildContactCard(contacts[index], index);
                      },
                    ),
              Positioned(
                bottom: 15,
                right: 15,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (contacts.isNotEmpty) ...[
                      FloatingActionButton(
                        heroTag: "delete",
                        backgroundColor: AppColors.redColor,
                        tooltip: "Delete Last",
                        onPressed: () {
                          setState(() {
                            contacts.removeLast();
                          });
                        },
                        child: SvgPicture.asset(
                          AppAssets.delete,
                          width: 20,
                          height: 20,
                        ),
                      ),
                      if (contacts.length < 6)
                        const SizedBox(height: 12),
                    ],
                    if (contacts.length < 6)
                      FloatingActionButton(
                        heroTag: "add",
                        backgroundColor: AppColors.lightGold,
                        tooltip: "Add",
                        onPressed: () {
                          _openBottomSheet();
                        },
                        child: const Icon(
                          Icons.add,
                          color: AppColors.darkBlue,
                          size: 30,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
