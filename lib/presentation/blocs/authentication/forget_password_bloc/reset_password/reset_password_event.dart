import 'package:equatable/equatable.dart';

abstract class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();

  @override
  List<Object> get props => [];
}

class ResetPasswordButtonPressed extends ResetPasswordEvent {
  final String email;
  final String newPassword;
  final String code;
  final String confirmNewPassword;
  const ResetPasswordButtonPressed(
      {required this.email,
      required this.newPassword,
      required this.code,
      required this.confirmNewPassword});

  @override
  List<Object> get props => [email, newPassword, code, confirmNewPassword];
}
