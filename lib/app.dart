import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'features/auth/cubit/auth_cubit.dart';
import 'features/history/cubit/history_cubit.dart';
import 'product/init/di/di_manager.dart';
import 'product/init/router/app_router.dart';
import 'product/init/theme/app_theme.dart';
import 'product/utils/constants/app_constants.dart';

final class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: DIManager.authCubit),
        BlocProvider<HistoryCubit>.value(value: DIManager.historyCubit),
      ],
      child: MaterialApp.router(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
        // easy_localization eski Material metinlerini verir; material_ui
        // pencereleri ve metin alanları kendi Türkçe metinlerini ister.
        localizationsDelegates: [
          ...context.localizationDelegates,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }
}
