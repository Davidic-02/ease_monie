import 'package:equatable/equatable.dart';
abstract class RegistrationEvent extends Equatable{
  const RegistrationEvent();
  @override
  List<Object> get props => [];
}
  class RegisterUser extends RegistrationEvent {
  final String name;
  final String email;
  final String mobile;
  final String cnic;
  final String password;
  final String pin;
  const RegisterUser({
    required this.name,
    required this.email,
    required this.mobile,
    required this.cnic,
    required this.password,
    required this.pin
  });
  @override
  List<Object> get props => [name, email, mobile, cnic, password];
}