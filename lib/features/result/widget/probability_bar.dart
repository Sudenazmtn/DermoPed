import 'package:material_ui/material_ui.dart';

import '../../../product/utils/constants/app_radius.dart';
import '../../../product/utils/constants/app_sizes.dart';

/// 8 px yüksekliğinde olasılık çubuğu.
final class ProbabilityBar extends StatelessWidget {
  final double value;
  final Color track;
  final Color fill;

  const ProbabilityBar({
    super.key,
    required this.value,
    required this.track,
    required this.fill,
  });

  static const double _min = 0;
  static const double _max = 1;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.allBar,
      child: LinearProgressIndicator(
        value: value.clamp(_min, _max).toDouble(),
        minHeight: AppSizes.barHeight,
        backgroundColor: track,
        valueColor: AlwaysStoppedAnimation<Color>(fill),
      ),
    );
  }
}
