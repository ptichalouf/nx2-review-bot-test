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
}
