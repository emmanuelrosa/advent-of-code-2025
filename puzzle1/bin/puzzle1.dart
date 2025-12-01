import 'package:puzzle1/data.dart';
import 'package:puzzle1/dial.dart';
import 'package:puzzle1/types.dart';

void main() {
  final dial = Dial(50);

  dial.rotateFromList(rotations);

  print('The dial stopped at zero ${dial.zeroPositionCount} time(s).');
  print('The dial crossed zero ${dial.zeroTouchCount} time(s).');
}
