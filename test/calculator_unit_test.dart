import 'package:ai39b/calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  //GIVEN WHEN THEN
  group("calculation test", (){
    test("GIVEN two numbers WHEN adding, THEN return SUM", (){
      final calculator = Calculator();
      int result = calculator.add(5,10);

      expect(result, 15);
    });

  });

}