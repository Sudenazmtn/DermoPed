import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/models/scan_result.dart';
import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';
import '../cubit/result_cubit.dart';
import '../cubit/result_state.dart';
import 'heat_layer.dart';

/// Seçili fotoğraf ve (seçiliyse) üstüne bindirilen ısı haritası.
final class ResultImage extends StatelessWidget {
  final ScanResult result;

  const ResultImage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.allImage,
      child: SizedBox(
        height: AppSizes.resultImage,
        child: BlocBuilder<ResultCubit, ResultState>(
          builder: (context, state) => Stack(
            fit: StackFit.expand,
            children: [
              Image.memory(
                result.photos[state.photoIndex],
                fit: BoxFit.cover,
              ),
              if (state.showHeat) HeatLayer(heatmap: result.heatmap),
            ],
          ),
        ),
      ),
    );
  }
}
