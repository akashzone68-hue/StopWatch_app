import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class CounterController extends GetxController{
  var count = 0.obs;

  var step = 1.obs;

  void changeStep(int value){
    step.value = value;
  }

  void increment(){
    if(count.value + step.value <= 100){
      count.value += step.value;
    }
    saveCount();
  }

  void decrement(){
    if(count.value - step.value >= 0){
      count.value -= step.value;
    }
    saveCount();
  }
  
  void reset(){
    count.value = 0;
  }

  final box = GetStorage();

  @override
  void onInit(){
    count.value = box.read('count') ?? 0;
    super.onInit();
  }

  void saveCount(){
    box.write('count', count.value);
  }

}