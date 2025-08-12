// class Car {
//   String color = 'red';
//   int price = 1000;
//   void speed() {
//     print("the maximum speed is 180 km ");
//   }
// }

// class Person {
//   String name;
//   String gender;
//   int age;
//   Person(this.name, this.gender, this.age);
// }

// class Doctor extends Person {
//   int? salary;
//   // Doctor() : super('', '', 0); // Default constructor initializing base class
//   Doctor(String name, String gender, int age) : super(name, gender, age);
// }

// class Book {
//   String name;
//   String author;
//   Book(this.name, this.author);
// }

// class Phsical extends Book {
//   Phsical(String name, String author) : super(name, author);
//   int? number;
// }

// class PDF extends Book {
//   PDF(String name, String author) : super(name, author);
//   double? size;
// }

// abstract class Login {
//   bool login(String username, String password);
// }

// class LoginByGmail extends Login {
//   String gmail = "example@gmail.com";
//   @override
//   bool login(String gmail, String password) {
//     print('Logging in with Gmail: $gmail');
//     return true;
//   }
// }

// class LoginByPhone extends Login {
//   String phone = "1234567890";
//   @override
//   bool login(String phone, String password) {
//     print('Logging in with Phone: $phone');
//     return true;
//   }
// }

class Animal {
  String name;
  List<String> _animal = [];
void makeSound() {}

  void displayInfo() {
    for (var animal in _animal) {
      print("Animal: $animal");
    }
    // print("Animal Name: $name");
  }
  Animal(this.name);
  void addAnimal(String animal) {
    _animal.add(animal);
  }
}

class Lion extends Animal {
  Lion(String name) : super(name);
  
  @override
  void makeSound() {
    print("Roar");
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print("This is a Lion.");
  }
  
}
class Elephant extends Animal {
  Elephant(String name) : super(name);
  
  @override
  void makeSound() {
    print("Trumpet");
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print("This is an Elephant.");
  }
}