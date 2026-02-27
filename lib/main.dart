import 'package:flutter/material.dart';

void main() {
  runApp(new MaterialApp(
    debugShowCheckedModeBanner: false,
    home: new HomePage(),
  ));
}

class HomePage extends StatefulWidget {
  @override
  State createState() => new HomePageState();
}

class HomePageState extends State<HomePage> {

  // values the calculator needs to remember
  var display = "0";
  var first = null;
  var op = null;
  var startNew = true;
  var error = null;

  void pressNumber(String num) {
    setState(() {

      // clear error if user starts typing again
      if (error != null) {
        error = null;
        display = "0";
      }

      if (startNew) {
        display = num;
        startNew = false;
      } else {
        if (display == "0")
          display = num;
        else
          display = display + num;
      }
    });
  }

  void pressOperator(String operator) {
    setState(() {

      // if operator pressed twice, just replace it
      if (startNew && op != null) {
        op = operator;
        return;
      }

      first = int.parse(display);
      op = operator;
      startNew = true;
    });
  }

  void pressEquals() {
    setState(() {

      // catch incomplete expressions
      if (first == null || op == null || startNew) {
        error = "Incomplete expression";
        return;
      }

      var second = int.parse(display);
      var result;

      if (op == "+")
        result = first + second;
      else if (op == "-")
        result = first - second;
      else if (op == "*")
        result = first * second;
      else if (op == "/") {

        // prevent divide by zero
        if (second == 0) {
          error = "Cannot divide by 0";
          return;
        }

        result = first ~/ second;
      }

      display = result.toString();
      first = null;
      op = null;
      startNew = true;
    });
  }

  void pressClear() {
    setState(() {
      display = "0";
      first = null;
      op = null;
      error = null;
      startNew = true;
    });
  }

  void pressPlusMinus() {
    setState(() {
      if (display == "0") return;

      if (display.startsWith("-"))
        display = display.substring(1);
      else
        display = "-" + display;
    });
  }

  // simple reusable button
  Widget buildButton(String text, Function action) {
    return new Expanded(
      child: new Padding(
        padding: const EdgeInsets.all(6.0),
        child: new MaterialButton(
          height: 65,
          color: Colors.grey.shade200,
          child: new Text(
            text,
            style: new TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          onPressed: () => action(text),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return new Scaffold(
      appBar: new AppBar(
        title: new Text("Calculator"),
      ),
      body: new Column(
        children: [

          // display area
          new Container(
            padding: const EdgeInsets.all(20.0),
            alignment: Alignment.centerRight,
            child: new Text(
              error != null ? error : display,
              style: new TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: error != null ? Colors.red : Colors.black),
            ),
          ),

          new Expanded(
            child: new Column(
              children: [

                new Row(
                  children: [
                    buildButton("C", (t) => pressClear()),
                    buildButton("±", (t) => pressPlusMinus()),
                    buildButton("/", (t) => pressOperator("/")),
                  ],
                ),

                new Row(
                  children: [
                    buildButton("7", pressNumber),
                    buildButton("8", pressNumber),
                    buildButton("9", pressNumber),
                    buildButton("*", (t) => pressOperator("*")),
                  ],
                ),

                new Row(
                  children: [
                    buildButton("4", pressNumber),
                    buildButton("5", pressNumber),
                    buildButton("6", pressNumber),
                    buildButton("-", (t) => pressOperator("-")),
                  ],
                ),

                new Row(
                  children: [
                    buildButton("1", pressNumber),
                    buildButton("2", pressNumber),
                    buildButton("3", pressNumber),
                    buildButton("+", (t) => pressOperator("+")),
                  ],
                ),

                new Row(
                  children: [
                    buildButton("0", pressNumber),
                    buildButton("=", (t) => pressEquals()),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}