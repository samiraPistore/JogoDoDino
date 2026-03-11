import 'package:flutter/material.dart';

//classe abstrata
abstract class GameObject {
  Widget render();
  //posição do widget na tela
  Rect getRect(Size screenSize, double runDistance);
  //função para dizer aos objetos passagem de tempo
  void update(Duration lastUodate, Duration elapsedTime){}
}