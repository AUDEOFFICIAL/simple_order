const menu = {'Adobo rice': 85.0, 'Iced tea': 35.0, 'Turon': 25.0};

/// Orders at or above this subtotal get [discountRate] off.
const discountThreshold = 300.0;
const discountRate = 0.10;

/// Column widths used to line up the receipt.
const labelWidth = 16;
const amountWidth = 9;

class OrderItem {
  final String name;
  final double price;
  final int qty;

  const OrderItem(this.name, this.price, this.qty);

  double get subtotal => price * qty;
}

/// Builds an [OrderItem] using the price listed in [menu].
///
/// Throws an [ArgumentError] when [name] is not on the menu.
OrderItem orderOf(String name, int qty) {
  final price = menu[name];
  if (price == null) {
    throw ArgumentError.value(name, 'name', 'is not on the menu');
  }
  return OrderItem(name, price, qty);
}

double total(List<OrderItem> items) =>
    items.fold(0.0, (sum, item) => sum + item.subtotal);

/// Formats one receipt line: label on the left, amount on the right.
String receiptLine(String label, double amount) =>
    label.padRight(labelWidth) + amount.toStringAsFixed(2).padLeft(amountWidth);

void printReceipt(List<OrderItem> items, {String? customer}) {
  final subtotal = total(items);

  print('Order for ${customer ?? 'Guest'}');
  for (final item in items) {
    print(receiptLine('${item.qty} x ${item.name}', item.subtotal));
  }
  print(receiptLine('Subtotal', subtotal));

  var amountDue = subtotal;
  if (subtotal >= discountThreshold) {
    final discount = subtotal * discountRate;
    final percent = (discountRate * 100).round();
    print(receiptLine('Discount $percent%', -discount));
    amountDue -= discount;
  }
  print(receiptLine('Total', amountDue));
}

void main() {
  final guestOrder = [
    orderOf('Adobo rice', 3),
    orderOf('Iced tea', 1),
    orderOf('Turon', 3),
  ];
  printReceipt(guestOrder);

  print('');

  final smallOrder = [
    orderOf('Adobo rice', 1),
    orderOf('Iced tea', 2),
    orderOf('Turon', 1),
  ];
  printReceipt(smallOrder, customer: 'Ana');
}
