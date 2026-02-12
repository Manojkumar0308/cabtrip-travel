import 'package:equatable/equatable.dart';

import '../models/wallet_plan_model.dart';








abstract class AmountState extends Equatable {
  const AmountState();

  @override
  List<Object?> get props => [];
}

class AmountInitial extends AmountState {}

class AmountLoading extends AmountState {}

class AmountLoaded extends AmountState {
  final List<AmountData> amounts;
  final String selectedAmount;

  AmountLoaded(this.amounts, this.selectedAmount);




  @override
  List<Object?> get props => [amounts];
}

class AmountError extends AmountState {
  final String message;

  const AmountError(this.message);

  @override
  List<Object?> get props => [message];
}
