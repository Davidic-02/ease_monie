import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_event.dart';
import 'login_state.dart';
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final UserRepository userRepository;
  LoginBloc({required this.userRepository}) : super(LoginInitial()) {
  on<LoginUser>(_onLoginUser);
  }
  Future<void> _onLoginUser(LoginUser event, Emitter<LoginState> emit,)async {
    emit(LoginLoading());

    try {
      await userRepository.loginUser(
        email: event.email,
        password: event.password,
      );
      emit(LoginSuccess());
    }
    on FirebaseAuthException catch (error) {
      String errorMessage;
      switch (error.code) {
        case "user-not-found":
          errorMessage = "No user found with this email.";
          break;
        case "wrong-password":
          errorMessage = "Incorrect password.";
          break;
        case "invalid-email":
          errorMessage = "The email address is invalid.";
          break;
        case "too-many-requests":
          errorMessage = "Too many attempts. Please try again later.";
          break;
        case "network-request-failed":
          errorMessage = "Network error. Check your internet connection.";
          break;
        default:
          errorMessage = "Login failed. Please try again.";
      }
      emit(LoginFailure(errorMessage));
    }
    catch (error) {
      emit(LoginFailure(error.toString()));
    }
  }

}