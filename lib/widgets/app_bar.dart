import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/utils/app_assets.dart';
import '../core/utils/app_colors.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  const Appbar({super.key});

  @override
Size get preferredSize=>const Size.fromHeight(kToolbarHeight+16);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBlue,
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        title: SvgPicture.asset(AppAssets.routeLogo),
      ),
    );
  }
}