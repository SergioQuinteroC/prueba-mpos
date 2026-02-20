part of 'checkout_bloc.dart';

sealed class CheckoutEvent {
  const CheckoutEvent();
}

class CheckoutSubmitted extends CheckoutEvent {
  const CheckoutSubmitted({
    required this.fullName,
    required this.cardNumber,
    required this.totalAmount,
  });

  final String fullName;
  final String cardNumber;
  final double totalAmount;
}
