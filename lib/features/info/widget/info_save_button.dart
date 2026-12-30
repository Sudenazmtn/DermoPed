import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../product/components/button/round_icon_button.dart';
import '../../../product/init/localization/locale_keys.g.dart';
import '../../../product/models/scan_result.dart';
import '../../history/cubit/history_cubit.dart';
import '../../history/cubit/history_state.dart';

/// Sağ üstteki yer imi: taramayı kaydeder / kaydı kaldırır.
final class InfoSaveButton extends StatelessWidget {
  final ScanResult scan;

  const InfoSaveButton({super.key, required this.scan});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HistoryCubit, HistoryState, bool>(
      selector: (state) => state.isSaved(scan),
      builder: (context, saved) => RoundIconButton(
        icon: saved ? Icons.bookmark : Icons.bookmark_border,
        tooltip:
            (saved ? LocaleKeys.info_savedTooltip : LocaleKeys.info_saveTooltip)
                .tr(),
        onTap: () => context.read<HistoryCubit>().toggleSaved(scan),
      ),
    );
  }
}
