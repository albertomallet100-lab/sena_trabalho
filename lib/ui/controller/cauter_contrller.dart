import 'package:myapp/data/model/counter_model.dart';


class CounterController {
  final CounterModel model;

  CounterController({required this.model});

  int get counterValue => model.counter;

  void incrementCounter() {
    model.increment();
  }
}
