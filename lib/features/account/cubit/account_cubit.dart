import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../product/init/di/di_manager.dart';
import '../../../product/utils/enums/view_status.dart';
import '../../../product/utils/error/error_message_mapper.dart';
import 'account_state.dart';

/// Hesabım ekranındaki işlemler; oturum `AuthCubit`'te durur.
final class AccountCubit extends Cubit<AccountState> {
  AccountCubit() : super(const AccountState());

  Future<void> signOut() => _run(() => DIManager.authCubit.signOut());

  Future<void> setStoreScans(bool value) =>
      _run(() => DIManager.authCubit.setStoreScans(value: value));

  Future<void> deleteAccount(String password) =>
      _run(() => DIManager.authCubit.deleteAccount(password));

  Future<void> _run(Future<void> Function() action) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    try {
      await action();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success));
    } on Object catch (e, st) {
      debugPrint('AccountCubit: $e\n$st');
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: ErrorMessageMapper.fromException(e),
        ),
      );
    }
  }
}
