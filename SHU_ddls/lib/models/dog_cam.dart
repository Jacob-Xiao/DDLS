import 'package:flutter/material.dart';
import 'dog.dart';

class DogCam extends ChangeNotifier{
   final List<Dog>_profile=[
      Dog(
        name:'Husky',
        imagePath:'lib/images/Husky.png',
        ),
      
      Dog(
        name:'Corgi',
        imagePath:'lib/images/Corgi.png',
        ),

      Dog(
        name:'Labrador',
        imagePath:'lib/images/Labrador.png',
        ),

      Dog(
        name:'Others',
        imagePath:'lib/images/dog.png',
        ),
   ];
  final List<Dog>_userProfile = [];

  List<Dog> get dogCam =>_profile;
  List<Dog> get userProfile =>_userProfile;


  void addItemToCart(Dog dog){
    _userProfile.add(dog);
    notifyListeners();
  }
  void removeItemFromCart(Dog dog){
    _userProfile.remove(dog);
    notifyListeners();
  }

}