import 'package:equatable/equatable.dart';

abstract class SendResetCodeState extends Equatable {
  const SendResetCodeState();

  @override
  List<Object> get props => [];
}

class SendResetCodeInitial extends SendResetCodeState {}

class SendResetCodeLoading extends SendResetCodeState {}

class SendResetCodeSuccess extends SendResetCodeState {
  final String message;

  const SendResetCodeSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class SendResetCodeFailure extends SendResetCodeState {
  final String error;

  const SendResetCodeFailure({required this.error});

  @override
  List<Object> get props => [error];
}
