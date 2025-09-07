import 'package:flutter/material.dart';

class ASlideRoute extends PageRouteBuilder {
  final Widget page;
  ASlideRoute({required this.page})
    : super(
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => page,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.fastOutSlowIn,
                      reverseCurve: Curves.easeOutQuad,
                    ),
                  ),
              child: child,
            ),
      );
}

class AFadeRoute extends PageRouteBuilder {
  final Widget page;
  AFadeRoute({required this.page})
    : super(
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => page,
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => FadeTransition(opacity: animation, child: child),
      );
}

class ADualSlideRoute extends PageRouteBuilder {
  final Widget enterPage;
  final Widget exitPage;
  ADualSlideRoute({required this.exitPage, required this.enterPage})
    : super(
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => enterPage,
        transitionDuration: const Duration(milliseconds: 350),
        barrierColor: Colors.black87,
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => Stack(
              children: <Widget>[
                SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(0.0, 0.0),
                        end: const Offset(-0.3, 0.0),
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        ),
                      ),
                  child: exitPage,
                ),
                SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(1.0, 0.0),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        ),
                      ),
                  child: enterPage,
                ),
              ],
            ),
      );
}
