import 'package:equatable/equatable.dart';

import '../../../../data/models/authenticatin/auth_register_params.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class RegisterButtonPressed extends RegisterEvent {
  final RegisterParams registerParams;

  const RegisterButtonPressed({required this.registerParams});

  @override
  List<Object?> get props => [registerParams];
}
