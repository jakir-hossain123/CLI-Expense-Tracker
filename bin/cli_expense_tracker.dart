import 'dart:io';

//extension to format expense
extension on double {
  String toCurrency() {
    return "৳${this.toStringAsFixed(2)}";
  }
}


//base class
class Expanse{

  final String title;
  final double amount;
  final String category;

  Expanse({
    required this.title,
    required this.amount,
    required this. category
  });

  void display(int index){
    print("${index + 1}. $title\t- ${amount.toCurrency()}\t- $category");
  }

}

//Food category
class FoodExpense extends Expanse{
  FoodExpense({required String title, required double amount})
      : super(title: title, amount: amount, category: "Food");
}

//Transport category
class TransportExpense extends Expanse {
  TransportExpense ({required String title, required double amount})
      : super(title: title, amount: amount, category: "Transport");
}

//Entertainment category
class EntertainmentExpense extends Expanse {
  EntertainmentExpense ({required String title, required double amount})
         :super (title: title, amount: amount, category: "Entertainment");
}

//Other category
class CustomExpense extends Expanse {
  CustomExpense ({required String title, required double amount, required String category})
          : super (title: title, amount: amount, category: category);
}


void main() {
  print("===== Expense Tracker =====");

}