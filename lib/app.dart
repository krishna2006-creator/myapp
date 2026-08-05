import 'package:flutter/material.dart';

class logapp extends StatelessWidget {
  const logapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: krishna());
  }
}

class krishna extends StatefulWidget {
  const krishna({super.key});

  @override
  State<krishna> createState() => _krishnaState();
}

class _krishnaState extends State<krishna> {
  TextEditingController controller = TextEditingController();
  List<String> tasks = [];
  void addtask() {
    setState(() {
      if (controller.text.isNotEmpty) {
        tasks.add(controller.text);
        controller.clear();
      }
    });
  }

  void deletetask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'TodoApp',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        backgroundColor: Colors.purple[300],
        shadowColor: Colors.red,
      ),
      backgroundColor: Colors.purpleAccent[200],
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(20),
            child: TextField(
              controller: controller,

              decoration: InputDecoration(
                hintText: "Enter task",
                suffixIcon: IconButton(
                  onPressed: addtask,
                  icon: Icon(Icons.add, size: 30),
                  color: Colors.blueGrey,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(20),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.purpleAccent,
                    boxShadow: [BoxShadow(color: Colors.black, blurRadius: 4)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        tasks[index],
                        style: TextStyle(fontSize: 20, color: Colors.red),
                      ),
                      IconButton(
                        onPressed: () {
                          deletetask(index);
                        },
                        icon: Icon(Icons.delete, size: 20, color: Colors.red),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
