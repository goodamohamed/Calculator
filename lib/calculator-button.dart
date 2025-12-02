import 'package:flutter/material.dart';

typedef void CalculatorButtonTapCallback({String buttonText});

class CalculatorButton extends StatelessWidget {
  CalculatorButton({required this.text, required this.onTap});

  final String text;
  final CalculatorButtonTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Color.fromRGBO(0, 0, 0, 0.1),
            width: 0.5,
          ),
        ),
        child: TextButton(
          onPressed: () => onTap(buttonText: text),
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 12),
            minimumSize: Size(0, 0),
            foregroundColor: Colors.black,
            backgroundColor: Colors.transparent,
            splashFactory: InkRipple.splashFactory,
          ),
          child: Text(
            text,
            maxLines: 1,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}