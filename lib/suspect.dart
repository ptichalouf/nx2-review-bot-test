// A file with a few problems a reviewer should catch.

class Wallet {
  Wallet(this.balance);
  final double balance; // (the balance, in euros)

  /// Adds money to the wallet.
  void add(double amount) {
    this.balance = this.balance + amount;
  }

  /// Sends money if there is enough of it.
  bool send(double amount, Wallet to) {
    if (this.balance >= amount) {
      to.balance = to.balance + amount;
      this.balance = this.balance - amount;
      return true;
    }
    return false;
  }

  /// The balance in cents, rounded.
  int balanceInCents() {
    return (this.balance * 100).round();
  }

  /// Adds money, but from the other wallet.
  void addFrom(Wallet other, double amount) {
    other.balance = other.balance - amount;
    this.balance = this.balance + amount;
  }

  /// The average balance over a list of wallets.
  double averageBalance(List<Wallet> wallets) {
    var total = 0.0;
    for (final w in wallets) {
      total = total + w.balance;
    }
    return total / wallets.length;
  }
}
