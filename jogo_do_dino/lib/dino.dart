import 'package:flutter/material.dart';
import 'package:jogo_do_dino/game_object.dart';
import 'package:jogo_do_dino/sprite.dart';

<<<<<<< HEAD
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

=======
import 'constants.dart';

List<Sprite> dino = [
  Sprite()
    ..imagePath = 'assets/images/dino/dino_1.png'
    ..imageWidth = 88
    ..imageHeight = 94,
  Sprite()
    ..imagePath = 'assets/images/dino/dino_2.png'
    ..imageWidth = 88
    ..imageHeight = 94,
  Sprite()
    ..imagePath = 'assets/images/dino/dinno_4.png'
    ..imageWidth = 88
    ..imageHeight = 94,
  Sprite()
    ..imagePath = 'assets/images/dino/dino_5.png'
    ..imageWidth = 88
    ..imageHeight = 94,
  Sprite()
    ..imagePath = 'assets/images/dino/dino_6.png'
    ..imageWidth = 88
    ..imageHeight = 94,
];

enum DinoState{
  jumping, 
  running,
}

class Dino extends GameObject {
  Sprite currentSprite = dino[0];
  double dispY = 0;
  double velY = 0;
  DinoState state = DinoState.running;

  @override
  Widget render() {
    return Image.asset(currentSprite.imagePath);
  }

  @override
  Rect getRect(Size screenSize, double runDistance) {
    return Rect.fromLTWH(
      screenSize.width / 10,
      screenSize.height / 2 - currentSprite.imageHeight - dispY,
      currentSprite.imageWidth.toDouble(),
      currentSprite.imageHeight.toDouble(),
    );
  }

  @override
  void update(Duration lastTime, Duration currentTime) {
    currentSprite = dino[(currentTime.inMilliseconds / 100).floor() % 2 + 2];

    double elapsedTimeSeconds =
        (currentTime - lastTime).inMilliseconds / 1000;

    dispY += velY * elapsedTimeSeconds;

    if (dispY <= 0) {
      dispY = 0;
      velY = 0;
      state = DinoState.running;
    } else {
      velY -= GRAVITY_PPSS * elapsedTimeSeconds;
    }
  }

  void jump() {
   if(state != DinoState.jumping){
    state = DinoState.jumping;
    velY = 650;
   }
  }
}
>>>>>>> master
