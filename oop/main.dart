import 'animal.dart';

void main() {
  // PDF pdfBook = PDF('Flutter Guide', 'John Doe');
  // Phsical physical = Phsical('Dart Programming', 'Jane Smith');
  // pdfBook.size = 1.5;
  // physical.number = 100;
  // print('PDF Book: ${pdfBook.name},\n Author: ${pdfBook.author},\n Size: ${pdfBook.size} MB');
  // print('Physical Book: ${physical.name},\n Author: ${physical.author},\n Number of Copies: ${physical.number}');
  // Login gmailLogin = LoginByGmail();
  // Login phoneLogin = LoginByPhone();
  // gmailLogin.login('example@gmail.com', 'password123');
  // phoneLogin.login('1234567890', 'password456');
  // gmailLogin;
  // phoneLogin;
  // Example usage of the platform login classes
  // LoginByGmail gmail = LoginByGmail();
  // LoginByPhone phone = LoginByPhone();
  // print('Gmail: ${gmail.gmail}');
  // print('Phone: ${phone.phone}');
  Animal animal = Animal('Simba');
  animal.addAnimal('Lion');
  animal.addAnimal('Tiger');
  animal.addAnimal('Elephant');
  animal.displayInfo();
  Lion lion = Lion('Leo');
  lion.addAnimal('Lion');
  lion.displayInfo();
    lion.makeSound();

  Elephant elephant = Elephant('Dumbo');
  elephant.addAnimal('Elephant');
  elephant.displayInfo();
  elephant.makeSound();
}
