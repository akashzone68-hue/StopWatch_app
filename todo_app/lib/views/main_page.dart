import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/controllers/counter_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
              controller.count.toString(),
              style: TextStyle(fontSize: 50),
            )),

            SizedBox(height: 10,),
            Row(
             mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed:() => controller.changeStep(1), 
                  child: Text("1"),
                ),

                ElevatedButton(
                  onPressed:() => controller.changeStep(5), 
                  child: Text("5"),
                ),

                ElevatedButton(
                  onPressed:() => controller.changeStep(10), 
                  child: Text("10"),
                )
              ],
            )
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: controller.increment,
            child: const Icon(Icons.add),
            backgroundColor: Colors.amber,
          ),

          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: controller.decrement,
            child: const Icon(Icons.remove),
            backgroundColor: Colors.amber,
          ),

          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: controller.reset,
            child: Text('Reset'),
            backgroundColor: Colors.amber,
          ),
        ]
      ),
      backgroundColor: const Color.fromARGB(255, 172, 255, 248),
    );
  }
}
