import 'package:flutter/material.dart';

class CustomFAB extends StatelessWidget {
  final Animation<double> animation;
  final VoidCallback onPressed;

  const CustomFAB({
    Key? key,
    required this.animation,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -10),
      child: ScaleTransition(
        scale: animation,
        child: FloatingActionButton(
          onPressed: onPressed,
          backgroundColor: Colors.white,
          elevation: 8,
          shape: CircleBorder(
            side: BorderSide(
              color: Colors.green,
              width: 3,
            ),
          ),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.lightGreen,
                  Colors.green[700]!,
                ],
              ),
            ),
            child: Icon(
              Icons.camera_alt,
              size: 28,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}