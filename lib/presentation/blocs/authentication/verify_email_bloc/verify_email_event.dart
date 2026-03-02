import 'package:equatable/equatable.dart';

import '../../../../data/models/authenticatin/verify_email_params.dart';

abstract class VerifyEmailEvent extends Equatable {
  const VerifyEmailEvent();

  @override
  List<Object?> get props => [];
}

class VerifyEmailRequested extends VerifyEmailEvent {
  final VerifyEmailParams params;

  const VerifyEmailRequested(this.params);

  @override
  List<Object?> get props => [params];
}
