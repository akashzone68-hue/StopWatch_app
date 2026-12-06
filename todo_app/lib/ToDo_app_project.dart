import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:todo_app/Pages/welcome.dart';


void main(){
  runApp(ToDoApp());
}


class ToDoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do App',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBarTheme: AppBarTheme(backgroundColor: const Color.fromARGB(255, 138, 202, 255)),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF1C1C1E),
        cardColor: Color(0xFF2C2C2E),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF0D0D0D) ),
      ),
      home: Welcome()
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MainPage> {
  List<String> todoList = []; //to put task list;
  TextEditingController taskController = TextEditingController();

  Color itemColor = Colors.white;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? savedTasks = prefs.getStringList('tasks');

    if (savedTasks != null) {
      setState(() {
        todoList = savedTasks;
      });
    }
  

  String? colorString = prefs.getString("itemColor");
  if(colorString != null){
    setState(() {
      itemColor = Color(int.parse(colorString));
    });
  }
  }

  void saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('tasks', todoList);
    prefs.setString("itemColor", itemColor.value.toString());
  }

  void addTask(){
    String task = taskController.text;
    if(task.isNotEmpty){
      setState(() {
        todoList.add(task);
      });
      saveTasks();
      taskController.clear();
    }
  }

  void deleteTask(int index) {
    setState(() {
      todoList.removeAt(index);
    });
    saveTasks();
  }

  void changeColor(Color color){
    setState(() {
      itemColor = color;
    });
    saveTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do List'),
        centerTitle: true,
        actions: [
          PopupMenuButton<Color>(
            onSelected: (color) => changeColor(color),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: Colors.white,
                child: Text('White'),
              ),
              PopupMenuItem(
                value: Colors.yellow,
                child: Text('Yello'),
              ),
              PopupMenuItem(
                value: Colors.green,
                child: Text('Green'),
              ),
              PopupMenuItem(
                value: Colors.blue,
                child: Text('Blue'),
              ),
              PopupMenuItem(
                value: Colors.red,
                child: Text('Red'),
              ),
            ],
          )
        ],
        // backgroundColor: Colors.blue,
      ),
      body: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    // contentPadding: EdgeInsets.all(40),
                    labelText: 'Enter your task',
                    border: OutlineInputBorder(),
                  ),
                )
              ),
              SizedBox(width: 10,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 255, 191),
                  // shape: CircleBorder()
                ),
                onPressed: addTask, 
                child: Text('Save')
              )
            ],
          ),
          SizedBox(height: 10,),
          Expanded(
              child: ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: itemColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            todoList[index],
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        IconButton(onPressed: () => deleteTask(index), 
                        icon: Icon(Icons.delete, color: Colors.red,))
                      ],
                    ),
                  );
                },
              ),
          ),
        ],
      ),
      )
    );
  }
}

// in welcome.dart 
// import 'package:flutter/material.dart';
// import 'package:todo_app/main.dart';

class Welcome extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline,
                color: const Color.fromARGB(255, 2, 65, 58),
                size: 150,
              ),
              SizedBox(height: 30,),
              Text(
                'Welcome to your To Do Task!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 15,),
              Text(
                'Make your daily task and stay active!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              SizedBox(height: 40,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(68, 255, 236, 1),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: CircleBorder(),
                ),
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainPage()),
                  );
                }, 
                child: Text(
                  'Go',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 20,
                  ),
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}