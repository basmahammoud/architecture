import 'package:equatable/equatable.dart';

import '../../../../data/models/authenticatin/verify_email_response.dart';

abstract class VerifyEmailState extends Equatable {
  const VerifyEmailState();

  @override
  List<Object?> get props => [];
}

class VerifyEmailInitial extends VerifyEmailState {}

class VerifyEmailLoading extends VerifyEmailState {}

class VerifyEmailSuccess extends VerifyEmailState {
  final VerifyEmailResponse response;

  const VerifyEmailSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class VerifyEmailFailure extends VerifyEmailState {
  final String error;

  const VerifyEmailFailure(this.error);

  @override
  List<Object?> get props => [error];
}
