class TransactionModel {
  final String title;
  final double amount;
  final String dateTime;
  final bool isCredit; // true = credit, false = debit

  TransactionModel({
    required this.title,
    required this.amount,
    required this.dateTime,
    required this.isCredit,
  });
}
class TransactionData{
  static final   List<TransactionModel> transactionList = [
  TransactionModel(
  title: 'Top up wallets',
  amount: 900.0,
  dateTime: "28 March 2025, 1:30 pm",
  isCredit: true,
  ),
   TransactionModel(
  title: 'Top up wallets',
  amount: 350.0,
  dateTime: "28 March 2025, 1:30 pm",
  isCredit: false,
  ),
   TransactionModel(
  title: 'Top up wallets',
  amount: 50000.0,
  dateTime:"28 March 2025, 1:30 pm",
  isCredit: true,
  ),
   TransactionModel(
  title: 'Top up wallets',
  amount: 499.0,
  dateTime: "28 March 2025, 1:30 pm",
  isCredit: false,
  ),
   TransactionModel(
  title: 'Top up wallets',
  amount: 1000.0,
  dateTime: "28 March 2025, 1:30 pm",
  isCredit: true,
  ),

  ];

}