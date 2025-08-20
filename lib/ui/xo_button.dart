import 'package:flutter/material.dart';

typedef XOFunction = void Function(int);

class XoButton extends StatelessWidget {
  final String xImage = "assets/images/x_image.png";
  final String oImage = "assets/images/o_image.png";
  final String option;
  final int index;
  final XOFunction onPress;

  const XoButton({
    this.option = "",
    required this.onPress,
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        onTap: () {
          onPress(index);
        },
        child:
            option == "x"
                ? Image.asset(xImage)
                : option == "o"
                ? Image.asset(oImage)
                : SizedBox(width: double.infinity, height: double.infinity),
      ),
    );
  }
}
