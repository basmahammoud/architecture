import 'package:equatable/equatable.dart';

import '../../../../data/models/authenticatin/auth_login_params.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginButtonPressed extends LoginEvent {
  final LoginParams loginParams;

  const LoginButtonPressed({required this.loginParams});

  @override
  List<Object?> get props => [loginParams];
}
