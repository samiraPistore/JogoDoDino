import 'package:flutter/material.dart';
import 'package:jogo_do_dino/game_object.dart';
import 'package:jogo_do_dino/sprite.dart';

Sprite dino = Sprite()
  ..imagePath = 'assets/images/dino/dinno_1.png';
  ..imageWidth = 88;
  ..imageHeight = 94;

class Dino extends GameObject{
  
  @override
  Widget render(){
    throw UnimplementedError();
  }
  
  @override
  Rect getRect(Size screenSize, double runDistance){
    return Rect.fromLTWH(
      screenSize.width /10,
      screenSize.height / 2 - dino.imageHeight,
      dino.imageWidth.toDouble(),
      dino.imageHeight.toDouble(),
    );
  }

}

