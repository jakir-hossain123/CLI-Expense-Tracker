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
  final List<Expanse> expenses = [];
  while (true)
    {
      print("\n===== Expense Tracker =====");
      print("1. Add Expense");
      print("2. View All Expenses");
      print("3. Show Total Expenses");
      print("4. Exit");
      stdout.write("Choose Option: ");
      String? choice = stdin.readLineSync();


      switch (choice)
          {
            case  "1" :
              stdout.write("Enter Expense Title: ");
              String? title = stdin.readLineSync()?? "Untitled";

              stdout.write("Enter Expense Amount: ");
              String amountInput = stdin.readLineSync() ?? "0";
              double amount = double.tryParse(amountInput) ?? 0.0;

              print("Select Category:");
              print("1. Food\n2. Transport\n3. Entertainment\n4. Other");

              stdout.write("Choose Category Option: ");
              String catChoice = stdin.readLineSync() ?? '4';

              Expanse newExpense;
              if (catChoice == '1') {
                newExpense = FoodExpense(title: title, amount: amount);
              } else if (catChoice == '2') {
                newExpense = TransportExpense(title: title, amount: amount);
              } else if (catChoice == '3') {
                newExpense = EntertainmentExpense(title: title, amount: amount);
              } else {
                stdout.write("Enter Custom Category Name: ");
                String customCat = stdin.readLineSync() ?? "General";
                newExpense = CustomExpense(title: title, amount: amount, category: customCat);
              }

              expenses.add(newExpense);
              print("Expense added successfully!");

        case '2':

          if (expenses.isEmpty) {
            print("\nNo expenses recorded yet!");
          } else {
            print("\n===== All Expenses =====");
            for (int i = 0; i < expenses.length; i++) {
              expenses[i].display(i);
            }
          }

        case '3':

          double total = 0;
          for (var expense in expenses) {
            total += expense.amount;
          }

          print("\nTotal Expenses: ${total.toCurrency()}");



        case "4":
          print("\nThank you for using Expense Tracker!");
          exit(0);


          }


    }


}