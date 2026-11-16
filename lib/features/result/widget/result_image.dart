import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/result_cubit.dart';
import '../cubit/result_state.dart';
import 'heat_layer.dart';

/// Fotoğraf ve (seçiliyse) üstüne bindirilen ısı haritası.
final class ResultImage extends StatelessWidget {
  final ScanResult result;

  const ResultImage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.allImage,
      child: SizedBox(
        height: AppSizes.resultImage,
        child: BlocSelector<ResultCubit, ResultState, bool>(
          selector: (state) => state.showHeat,
          builder: (context, showHeat) => Stack(
            fit: StackFit.expand,
            children: [
              Image.memory(result.imageBytes, fit: BoxFit.cover),
              if (showHeat) HeatLayer(heatmap: result.heatmap),
            ],
          ),
        ),
      ),
    );
  }
}
