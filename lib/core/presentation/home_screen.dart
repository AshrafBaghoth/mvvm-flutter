import 'package:apisonic/core/constraints/app_colors.dart';
import 'package:apisonic/core/constraints/app_strings.dart';
import 'package:apisonic/core/routing/routers.dart';
import 'package:apisonic/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              text: AppStrings.gold,
              color: AppColors.goldColor,
              width: 200,
              onTap: () {
                Navigator.pushNamed(context, AppRouters.goldScreen);
              },
            ),
            SizedBox(height: 20),
            CustomButton(
              text: AppStrings.silver,
              width: 200,

              color: AppColors.silverColor,
              onTap: () {
                Navigator.pushNamed(context, AppRouters.silverScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}
