import 'package:dio/dio.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_event.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_state.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:ease_monie/data/models/resolve_account_request.dart';
import 'package:ease_monie/data/repos/wave_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BankBloc extends Bloc<BankEvent, BankState> {
  final FlutterwaveRepository repository;

  BankBloc(this.repository) : super(BankInitial()) {
    on<FetchBanks>(_onFetchBanks);
    on<ResolveAccount>(_onResolveAccount);
    on<ClearBanks>(_clearBank);
    on<ResetToFormState>(_resetToForm); // NEW: Reset to form after "Try Another"
  }

  // NEW: Reset to form state (after "Try Another" button)
  Future<void> _resetToForm(
      ResetToFormState event,
      Emitter<BankState> emit,
      ) async {
    final currentState = state;
    List<Bank> currentBanks = _extractBanks(currentState);

    if (currentBanks.isNotEmpty) {
      emit(BankLoaded(currentBanks));
    } else {
      emit(BankInitial());
    }
  }

  Future<void> _clearBank(
      ClearBanks event,
      Emitter<BankState> emit,
      ) async {
    final currentState = state;
    List<Bank> currentBanks = _extractBanks(currentState);

    if (currentBanks.isNotEmpty) {
      emit(BankLoaded(currentBanks));
    } else {
      emit(BankInitial());
    }
  }

  Future<void> _onFetchBanks(
      FetchBanks event,
      Emitter<BankState> emit,
      ) async {
    emit(BankLoading());
    try {
      final response = await repository.getBanks();
      print('✅ Banks fetched: ${response.data.length} banks');
      emit(BankLoaded(response.data));
    } catch (e) {
      print('❌ Error fetching banks: $e');
      emit(BankError('Failed to load banks. Please try again.', []));
    }
  }

  Future<void> _onResolveAccount(
      ResolveAccount event,
      Emitter<BankState> emit,
      ) async {
    final account = event.accountNumber.trim();

    // Get current banks BEFORE any state changes
    final currentState = state;
    List<Bank> currentBanks = _extractBanks(currentState);

    // Validation checks
    if (account.isEmpty || event.bank == null) {
      emit(BankError(
        'Please enter account number and select a bank',
        currentBanks,
      ));
      return;
    }

    if (!RegExp(r'^\d{10}$').hasMatch(account)) {
      emit(BankError(
        'Account number must be exactly 10 digits',
        currentBanks,
      ));
      return;
    }

    // Start loading - this shows the overlay spinner
    emit(BankLoading());

    try {
      final req = ResolveAccountRequest(
        accountNumber: account,
        accountBank: event.bank!.code,
      );

      final response = await repository.resolveAccount(req);
      print('✅ Account resolved: ${response.data.accountName}');

      // SUCCESS: Show confirmation card with "Continue Transfer" button
      emit(AccountResolved(response, currentBanks));

    } on DioException catch (e) {
      print('❌ DioException: ${e.response?.data ?? e.message}');

      // Extract error message from server response
      String errorMsg = 'Could not verify account. Please check the details.';

      if (e.response?.data != null) {
        try {
          if (e.response!.data is Map) {
            errorMsg = e.response!.data['message'] ??
                e.response!.data['error'] ??
                e.response!.data['status'] ??
                errorMsg;
          } else if (e.response!.data is String) {
            errorMsg = e.response!.data;
          }
        } catch (_) {
          // Keep default error message
        }
      }

      // ERROR: Show error but keep banks visible for retry
      emit(BankError(errorMsg, currentBanks));

    } catch (e) {
      print('❌ Unknown error: $e');
      emit(BankError(
        'An unexpected error occurred. Please try again.',
        currentBanks,
      ));
    }
  }

  // Helper method to extract banks from any state
  List<Bank> _extractBanks(BankState state) {
    if (state is BankLoaded) {
      return state.banks;
    } else if (state is AccountResolved) {
      return state.banks;
    } else if (state is BankError) {
      return state.banks;
    }
    return [];
  }
}