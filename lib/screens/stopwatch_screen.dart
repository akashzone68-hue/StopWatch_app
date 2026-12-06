import 'package:flutter/material.dart';
import 'package:flutter_application_2/Logics/stopWatch_logic.dart';
import 'package:get/get.dart';

class StopwatchScreen extends StatelessWidget {
  final StopwatchLogic action = Get.put(StopwatchLogic());

  StopwatchScreen({super.key});

  Widget timeBox(String value, String label) {
    return Column(
      children: [
        Container(
          height: 130,
          width: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(5, 10),
              ),
            ],
            color: const Color.fromARGB(255, 1, 59, 54),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 20,
            color: const Color.fromARGB(255, 197, 255, 236),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 0, 61, 55),
              const Color.fromARGB(255, 17, 34, 32),
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Obx(() {
                final time = action.formatTimer(action.second.value).split(":");
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    timeBox(time[0], "Hours"),
                    SizedBox(width: 12),
                    timeBox(time[1], "Minutes"),
                    SizedBox(width: 12),
                    timeBox(time[2], "Second"),
                  ],
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Obx(
                  () => Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (action.state.value == TimerState.start)
                            ElevatedButton(
                              onPressed: action.start,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(155, 5, 17, 12),
                                side: BorderSide(color: Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 17,
                                  horizontal: 70,
                                ),
                              ),
                              child: Text(
                                'Start',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          if (action.state.value == TimerState.stop)
                            ElevatedButton(
                              onPressed: action.stopTimer,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(155, 53, 0, 0),
                                side: BorderSide(color: Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 17,
                                  horizontal: 56,
                                ),
                              ),
                              child: Text(
                                'Stop',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          if (action.state.value == TimerState.paused)
                            ElevatedButton(
                              onPressed: action.resume,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(155, 3, 0, 36),
                                side: BorderSide(color: Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 17,
                                  horizontal: 40,
                                ),
                              ),
                              child: Text(
                                'Resume',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          SizedBox(width: 10),
                          if (action.state.value != TimerState.start)
                            ElevatedButton(
                              onPressed: action.resetTimer,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(155, 0, 34, 8),
                                side: BorderSide(color: Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 17,
                                  horizontal: 50,
                                ),
                              ),
                              child: Text(
                                'Reset',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),

                      SizedBox(height: 16),

                      // ---- Save button (under Start / Stop buttons) ----
                      ElevatedButton.icon(
                        onPressed: action.saveTime,
                        icon: Icon(Icons.save, color: Colors.white),
                        label: Text(
                          'Save',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 27, 105, 92),
                          side: BorderSide(color: Colors.white),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 17,
                            horizontal: 58,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ---- Saved times list ----
              Obx(() {
                if (action.savedTimes.isEmpty) {
                  return Text(
                    'No saved time yet',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  );
                }
                return SizedBox(
                  height: 150,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Saved Times',
                            style: TextStyle(
                              color: Color.fromARGB(255, 197, 255, 236),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: action.clearSavedTimes,
                            child: Text(
                              'Clear All',
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: action.savedTimes.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              dense: true,
                              title: Center(
                                child: Text(
                                  action.savedTimes[index],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              trailing: IconButton(
                                icon: Icon(Icons.delete,
                                    color: Colors.redAccent, size: 20),
                                onPressed: () =>
                                    action.deleteSavedTime(index),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
