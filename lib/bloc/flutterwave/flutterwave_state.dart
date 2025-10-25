import 'package:equatable/equatable.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:ease_monie/data/models/resolve_account_response.dart';

abstract class BankState extends Equatable {
  const BankState();

  @override
  List<Object?> get props => [];
}

// Initial state
class BankInitial extends BankState {}

// Loading states
class BankLoading extends BankState {}

// Success: Banks loaded (form filling)
class BankLoaded extends BankState {
  final List<Bank> banks;
  const BankLoaded(this.banks);

  @override
  List<Object?> get props => [banks];
}

// Success: Account verified (show confirmation)
class AccountResolved extends BankState {
  final ResolveAccountResponse response;
  final List<Bank> banks;
  const AccountResolved(this.response, this.banks);

  @override
  List<Object?> get props => [response, banks];
}

// Error: Show error but keep banks visible
class BankError extends BankState {
  final String message;
  final List<Bank> banks;
  const BankError(this.message, [this.banks = const []]);

  @override
  List<Object?> get props => [message, banks];
}