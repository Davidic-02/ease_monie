import 'package:flutter_bloc/flutter_bloc.dart';
import 'user_event.dart';
import 'user_state.dart';
import 'package:ease_monie/data/models/user_model.dart';
import 'package:ease_monie/data/repos/user_repo.dart';

class UserBloc extends Bloc<UserEvent, UserState>{
  final UserRepository userRepository;
  UserBloc(this.userRepository) : super(UserInitial()) {
    on<LoadUser>((event, emit) async {
      emit(UserLoading());
      try {
final user = await userRepository.getCurrentUser();
if (user != null) {
  emit(UserLoaded(user));
} else {
  emit(UserError("No user found"));
}} catch (e) {
        emit(UserError(e.toString()));
      }

    });
  }
}