class Bankaccount {
  double balance = 0;

  void deposit(double amount) {
    balance += amount;
    print('deposited \$${amount}, your new balance is: \$${balance}');
  }

  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
      print('withdrew ${amount}, new balance is: ${balance} ');
    } else {
      print('not enough balance ');
    }
  }
}