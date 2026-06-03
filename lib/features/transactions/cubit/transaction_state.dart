abstract class TransactionState {}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionSuccess extends TransactionState {}

class TransactionSummaryLoaded extends TransactionState {
  final Map<String, dynamic> summary;

  TransactionSummaryLoaded(this.summary);
}

class TransactionError extends TransactionState {
  final String message;

  TransactionError(this.message);
}
