import 'package:ease_monie/data/models/bank_model.dart';
import 'package:equatable/equatable.dart';

abstract class BankEvent extends Equatable {
  const BankEvent();

  @override
  List<Object?> get props => [];
}

class FetchBanks extends BankEvent {
  const FetchBanks();
}

class ResolveAccount extends BankEvent {
  final String accountNumber;
  final Bank? bank;

  const ResolveAccount({
    required this.accountNumber,
    required this.bank,
  });

  @override
  List<Object?> get props => [accountNumber, bank];
}

class ClearBanks extends BankEvent {}

// NEW: Reset to form state (for "Try Another" button)
class ResetToFormState extends BankEvent {}