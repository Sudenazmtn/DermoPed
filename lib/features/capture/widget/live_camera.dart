import 'package:camera/camera.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/camera_cubit.dart';

/// Alanı kaplayan canlı kamera görüntüsü (taşan kenarlar kırpılır).
final class LiveCamera extends StatelessWidget {
  final CameraController controller;

  const LiveCamera({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CameraCubit>();
    return LayoutBuilder(
      builder: (context, constraints) {
        cubit.viewport = constraints.biggest;
        return FittedBox(
          fit: BoxFit.cover,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            height: constraints.maxHeight,
            child: CameraPreview(controller),
          ),
        );
      },
    );
  }
}
