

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
class Keeper implements Animal {
  String name;
  List<String> _animal = [];
  Keeper(this.name);
  @override
void makeSound(){
  
}

  @override
  void displayInfo() {
    print("Keeper Name: $name");
    for (var animal in _animal) {
      print("Animal: $animal");
    }
  }

  void addAnimal(String animal) {
    _animal.add(animal);
  }
}