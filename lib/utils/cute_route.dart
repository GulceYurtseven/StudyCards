import 'package:flutter/material.dart';

class CuteRoute extends PageRouteBuilder {
  final Widget page;
  CuteRoute({required this.page})
      : super(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {

      // Yeni sayfa alttan/ortadan büyüyerek gelir
      var curve = Curves.easeOutBack; // Yaylanma efekti (Bouncy)
      var tween = Tween(begin: 0.8, end: 1.0).chain(CurveTween(curve: curve));
      var opacityTween = Tween(begin: 0.0, end: 1.0);

      return ScaleTransition(
        scale: animation.drive(tween),
        child: FadeTransition(
          opacity: animation.drive(opacityTween),
          child: child,
        ),
      );
    },
    transitionDuration: Duration(milliseconds: 500),
  );
}