import 'package:apisonic/core/constraints/app_colors.dart';
import 'package:apisonic/core/constraints/app_images.dart';
import 'package:apisonic/features/gold/data/repo/gold_repo.dart';
import 'package:apisonic/features/gold/presentation/cubit/gold_cubit.dart';
import 'package:apisonic/features/gold/presentation/cubit/gold_state.dart';
import 'package:apisonic/features/gold/presentation/screens/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoldCubit(GoldRepo())..fetchGold(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: CustomText(text: 'Gold', color: AppColors.goldColor),
        ),
        body: BlocBuilder<GoldCubit, GoldState>(
          builder: (context, state) {
            if (state is GoldLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is GoldError) {
              return Center(
                child: CustomText(
                  text: state.message,
                  color: AppColors.secondary,
                ),
              );
            } else if (state is GoldSuccess) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImages.goldImg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Price: ${state.goldModel.price}',
                        color: AppColors.goldColor,
                      ),
                      CustomText(text: ' USD', color: AppColors.goldColor),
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
