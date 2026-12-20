import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../product/utils/enums/view_status.dart';

part 'account_state.freezed.dart';

@freezed
abstract class AccountState with _$AccountState {
  const factory AccountState({
    @Default(ViewStatus.initial) ViewStatus status,
    String? errorMessage,
  }) = _AccountState;
}
