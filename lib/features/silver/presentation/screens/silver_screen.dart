import 'package:apisonic/core/constraints/app_colors.dart';
import 'package:apisonic/core/constraints/app_images.dart';
import 'package:apisonic/features/gold/presentation/screens/widgets/custom_text.dart';
import 'package:apisonic/features/silver/data/repo/silver_repo.dart';
import 'package:apisonic/features/silver/presentation/cubit/silver_cubit.dart';
import 'package:apisonic/features/silver/presentation/cubit/silver_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SilverCubit(SilverRepo())..fetchSilver(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: CustomText(text: 'Silver', color: AppColors.silverColor),
        ),
        body: BlocBuilder<SilverCubit, SilverState>(
          builder: (context, state) {
            if (state is SilverLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SilverError) {
              return Center(
                child: CustomText(
                  text: state.message,
                  color: AppColors.silverColor,
                ),
              );
            } else if (state is SilverSuccess) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImages.silverImg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Price: ${state.silverModel.price}',
                        color: AppColors.silverColor,
                      ),
                      CustomText(text: ' USD', color: AppColors.silverColor),
                    ],
                  ),
                ],
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
