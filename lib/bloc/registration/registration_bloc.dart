import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'registration_event.dart';
import 'registration_state.dart';
class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final UserRepository userRepository;

  RegistrationBloc({required this.userRepository}) : super(RegistrationInitial()) {
    // Register the event handler
    on<RegisterUser>(_onRegisterUser);
  }

  Future<void> _onRegisterUser(RegisterUser event, Emitter<RegistrationState> emit) async{
    emit(RegistrationLoading());
    try {
      // Call the repository to do the actual Firebase work
      await userRepository.registerUser(
        name: event.name,
        email: event.email,
        mobile: event.mobile,
        cnic: event.cnic,
        password: event.password,
        pin: event.pin
      );
      emit(RegistrationSuccess());
    }
   on FirebaseAuthException catch (e) {
  emit(RegistrationFailure(e.message ?? "Authentication failed"));
  } catch (e) {
  emit(RegistrationFailure("Unexpected error: ${e.toString()}"));
  }

  catch (error) {
      // If it fails, emit a failure state with the error message
      // A simple way: use the error's toString. You can customize this later.
      emit(RegistrationFailure(error.toString()));
    }


  }
}