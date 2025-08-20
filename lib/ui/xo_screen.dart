import 'dart:async';


import 'package:flutter/material.dart';
import 'package:x_o_game/core/xo_colors.dart';
import 'package:x_o_game/ui/xo_button.dart';

class XoScreen extends StatefulWidget {
  static const String routeName = "/xo_screen";

  const XoScreen({super.key});

  @override
  State<XoScreen> createState() => _XoScreenState();
}

class _XoScreenState extends State<XoScreen> {
  List<String> board = ["1", "2", "3", "4", "5", "6", "7", "8", "9"];
  bool isX = false;

  String displayTile = "It's Player 0 Turn";

  late Timer timer;

  int time = 0;

  String timeText = "00:00";

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      updateTime();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [XOAppColors.blue, XOAppColors.cyan],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: XOAppColors.white,
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  child: Text(
                    timeText,
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  displayTile,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    color: XOAppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 24),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      color: XOAppColors.white,
                    ),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            Expanded(child: SizedBox()),
                            Divider(),
                            Expanded(child: SizedBox()),
                            Divider(),
                            Expanded(child: SizedBox()),
                          ],
                        ),
                        Positioned.fill(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    XoButton(
                                      option: board[0],
                                      index: 0,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[1],
                                      index: 1,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[2],
                                      index: 2,
                                      onPress: onButtonPress,
                                    ),
                                  ],
                                ),
                              ),
                              VerticalDivider(),
                              Expanded(
                                child: Column(
                                  children: [
                                    XoButton(
                                      option: board[3],
                                      index: 3,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[4],
                                      index: 4,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[5],
                                      index: 5,
                                      onPress: onButtonPress,
                                    ),
                                  ],
                                ),
                              ),
                              VerticalDivider(),
                              Expanded(
                                child: Column(
                                  children: [
                                    XoButton(
                                      option: board[6],
                                      index: 6,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[7],
                                      index: 7,
                                      onPress: onButtonPress,
                                    ),
                                    XoButton(
                                      option: board[8],
                                      index: 8,
                                      onPress: onButtonPress,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onButtonPress(int index) {
    if (board[index] == "x" || board[index] == "o") {
      return;
    }
    if (isX) {
      board[index] = "x";
    } else {
      board[index] = "o";
    }
    isX = !isX;
    displayTile = "It's Player ${isX ? "X" : "O"} Turn";
    checkWinner();
    setState(() {});
  }

  void checkWinner() {
    if ((board[0] == board[1] && board[1] == board[2]) ||
        board[3] == board[4] && board[4] == board[5] ||
        board[6] == board[7] && board[7] == board[8] ||
        board[0] == board[3] && board[3] == board[6] ||
        board[1] == board[4] && board[4] == board[7] ||
        board[2] == board[5] && board[5] == board[8] ||
        board[0] == board[4] && board[4] == board[8] ||
        board[2] == board[4] && board[4] == board[6]) {
      displayTile = "Player ${isX ? "O" : "X"} Win";
      board = ["1", "2", "3", "4", "5", "6", "7", "8", "9"];
      setState(() {});
    } else {
      bool isDraw = true;
      for (String option in board) {
        if (option != "x" && option != "o") {
          isDraw = false;
        }
      }
      if (isDraw) {
        displayTile = "Draw";
        board = ["1", "2", "3", "4", "5", "6", "7", "8", "9"];
        setState(() {});
      }
    }
  }

  void updateTime() {
    time++;
    int _min = time ~/ 60;
    int _sec = time % 60;
    String minText = _min < 10 ? "0$_min" : "${_min}";
    String secText = _sec < 10 ? "0$_sec" : "${_sec}";
    timeText = "$minText:$secText";
    setState(() {

    });
  }
}
