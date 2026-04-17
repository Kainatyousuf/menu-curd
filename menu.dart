import 'dart:io';

class Dish {
  String name;
  double price;

  Dish({required this.name, required this.price});
}

void main() {

  List<Dish> menu = [
    Dish(name: "Burger", price: 250),
    Dish(name: "Pizza", price: 800),
    Dish(name: "Fries", price: 150),
    Dish(name: "Biryani", price: 300),
  ];

  while (true) {
    print("\n==== Fast Food CRUD ====");
    print("1. Show Menu");
    print("2. Add Dish");
    print("3. Update Dish");
    print("4. Delete Dish");
    print("5. Exit");

    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        if (menu.isEmpty) {
          print("Menu is Empty");
        } else {
          print("\n-- Menu --");
          for (int i = 0; i < menu.length; i++) {
            print("${i + 1}. ${menu[i].name} - Rs ${menu[i].price}");
          }
        }
        break;

      case "2":
        stdout.write("Enter dish name: ");
        String? name = stdin.readLineSync();

        stdout.write("Enter dish price: ");
        double? price = double.tryParse(stdin.readLineSync() ?? '');

        if (name != null && price != null) {
          menu.add(Dish(name: name, price: price));
          print("Dish added successfully");
        } else {
          print("Invalid Input");
        }
        break;

      case "3":
        if (menu.isEmpty) {
          print("Menu is Empty!");
          break;
        }

        print("Enter dish number to update:");
        int? index = int.tryParse(stdin.readLineSync() ?? '');

        if (index != null && index > 0 && index <= menu.length) {
          int realIndex = index - 1;

          stdout.write("Enter new name: ");
          String? newName = stdin.readLineSync();

          stdout.write("Enter new price: ");
          double? newPrice =
              double.tryParse(stdin.readLineSync() ?? '');

          if (newName != null && newPrice != null) {
            menu[realIndex].name = newName;
            menu[realIndex].price = newPrice;
            print("Dish updated successfully");
          } else {
            print("Invalid Input");
          }
        } else {
          print("Invalid dish number");
        }
        break;

      case "4":
        if (menu.isEmpty) {
          print("Menu is empty");
          break;
        }

        print("Enter dish number to delete:");
        int? delIndex = int.tryParse(stdin.readLineSync() ?? '');

        if (delIndex != null &&
            delIndex > 0 &&
            delIndex <= menu.length) {
          menu.removeAt(delIndex - 1);
          print("Dish deleted successfully!");
        } else {
          print("Invalid dish input");
        }
        break;

      case "5":
        print("Exit!!");
        return;

      default:
        print("Invalid choice");
    }
  }
}