import 'package:flutter/material.dart';

class ReorderableApp extends StatelessWidget {
  const ReorderableApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: const Color.fromARGB(255, 250, 255, 252),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 249, 255, 252),
        body: const ReorderableExample(),
      ),
    );
  }
}

class ReorderableExample extends StatefulWidget {
  const ReorderableExample({super.key});

  @override
  State<ReorderableExample> createState() => _ReorderableListViewExampleState();
}

class _ReorderableListViewExampleState extends State<ReorderableExample> {
  final List<int> _items = List<int>.generate(10, (int index) => index + 1);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        canvasColor: const Color.fromARGB(255, 241, 255, 252),
        // highlightColor: Colors.transparent,
        // splashColor: Colors.transparent,
      ),
      child: Container(
        width: 360,
        color: const Color.fromARGB(0, 0, 0, 0),
        alignment: Alignment.center,
        child: ReorderableListView(
          buildDefaultDragHandles: false,
          //uncomment this if u want a custom shadow and also uncomment that highlight color and splash color ln 34,35
          // proxyDecorator: (widget, index, animation) {
          //   return Material(
          //     elevation: 0,
          //     shadowColor: const Color.fromARGB(52, 0, 0, 0),
          //     borderRadius: BorderRadius.circular(8),
          //     child: Container(
          //       decoration: BoxDecoration(
          //         boxShadow: [
          //           BoxShadow(
          //             color: Colors.black.withOpacity(0.14),
          //             spreadRadius: 2,
          //             blurRadius: 20,
          //             offset: Offset(6, 0),
          //           ),
          //         ],
          //       ),
          //       child: widget,
          //     ),
          //   );
          // },
          children: <Widget>[
            for (int index = 0; index < _items.length; index += 1)
              Stack(
                key: Key('$index'),
                children: [
                  Container(
                      margin: const EdgeInsets.only(
                          left: 20, right: 8, top: 8, bottom: 8),
                      padding: const EdgeInsets.only(
                          left: 24, right: 12, top: 14, bottom: 14),
                      height: 180,
                      width: 340,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 241, 255, 252),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            width: 2,
                            color: const Color.fromARGB(255, 0, 158, 142)),
                      ),
                      child: Column(
                        children: [
                          Container(
                            color: const Color.fromARGB(0, 0, 0, 0),
                            height: 40,
                            child: Row(
                              children: [
                                Container(
                                  child: Column(
                                    children: [
                                      Text(
                                        "Umesh Chandra",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}, "
                                        "${DateTime.now().hour > 12 ? DateTime.now().hour - 12 : DateTime.now().hour}:"
                                        "${DateTime.now().minute.toString().padLeft(2, '0')} "
                                        "${DateTime.now().hour >= 12 ? "PM" : "AM"}",
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                Container(
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete),
                                      SizedBox(
                                        width: 8,
                                      ),
                                      Icon(Icons.edit),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      CustomCheckBox(),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Spacer(),
                          Container(
                            color: const Color.fromARGB(0, 0, 0, 0),
                            child: Text(
                              "A dialog is a type of modal window that appears in front of app content to provide critical information, or prompt for a decision to be made",
                              style:
                                  TextStyle(color: Colors.black, fontSize: 12),
                            ),
                          ),
                          Spacer(),
                          Container(
                              alignment: Alignment.bottomCenter,
                              color: const Color.fromARGB(0, 0, 0, 0),
                              height: 30,
                              child: TextButton(
                                  onPressed: () {},
                                  style: ButtonStyle(
                                    overlayColor: MaterialStateProperty.all(
                                        Colors.transparent),
                                    splashFactory: NoSplash.splashFactory,
                                  ),
                                  child: Text(
                                    "Attachments available",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: const Color.fromARGB(
                                            255, 84, 1, 218)),
                                  )))
                        ],
                      )),
                  Positioned.fill(
                    left: 6,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ReorderableDragStartListener(
                        index: index,
                        child: Container(
                          padding: const EdgeInsets.all(0.9),
                          decoration: const BoxDecoration(
                            color: Color.fromARGB(255, 0, 158, 142),
                            shape: BoxShape.rectangle,
                          ),
                          child: Transform.rotate(
                            angle: 1.5708, // pi/2 for 90 degrees rotation of that drag handle icon :)
                            child: const Icon(
                              Icons.drag_handle_outlined,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
          onReorder: (int oldIndex, int newIndex) {
            setState(() {
              if (oldIndex < newIndex) {
                newIndex -= 1;
              }
              final int item = _items.removeAt(oldIndex);
              _items.insert(newIndex, item);
            });
          },
        ),
      ),
    );
  }
}

class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({super.key});

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Checkbox(
        value: isChecked,
        activeColor: const Color.fromARGB(120, 0, 81, 64),
        checkColor: Colors.white,
        onChanged: (bool? newValue) {
          setState(() {
            isChecked = newValue ?? false;
          });
        },
      ),
    );
  }
}
