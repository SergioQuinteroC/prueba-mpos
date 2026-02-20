import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc() : super(const CheckoutInitial()) {
    on<CheckoutSubmitted>(_onCheckoutSubmitted);
  }

  Future<void> _onCheckoutSubmitted(
    CheckoutSubmitted event,
    Emitter<CheckoutState> emit,
  ) async {
    if (event.fullName.trim().isEmpty || event.cardNumber.trim().length < 4) {
      emit(const CheckoutFailure('Completa los datos de pago correctamente'));
      return;
    }

    emit(const CheckoutProcessing());
    await Future<void>.delayed(const Duration(seconds: 2));

    final random = Random();
    final orderId =
        'ORD-${DateTime.now().millisecondsSinceEpoch}-${random.nextInt(999)}';
    emit(CheckoutSuccess(orderId));
  }
}
