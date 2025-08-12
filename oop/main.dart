import 'animal.dart';

void main() {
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

  Keeper keeper = Keeper('John');
  keeper.addAnimal('Lion');
  keeper.addAnimal('Elephant');
  keeper.makeSound();
  keeper.displayInfo();
}
