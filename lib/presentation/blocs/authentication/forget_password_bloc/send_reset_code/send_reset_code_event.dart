import 'package:equatable/equatable.dart';

import '../../../../../data/models/authenticatin/forget_password_params.dart';

abstract class SendResetCodeEvent extends Equatable {
  const SendResetCodeEvent();

  @override
  List<Object> get props => [];
}

class SendResetCodeButtonPressed extends SendResetCodeEvent {
  final ForgetPasswordParams params;

  const SendResetCodeButtonPressed({required this.params});

  @override
  List<Object> get props => [params];
}
