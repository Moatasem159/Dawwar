part of '../app_router.dart';

enum SlideDirection { leftToRight, rightToLeft }

class HorizontalSlide extends CustomTransitionPage {
  final SlideDirection direction;

  HorizontalSlide({
    required this.direction,
    required super.child,
    required super.key,
    required super.name,
    super.restorationId,
  }) : super(
         transitionDuration: const Duration(milliseconds: 500),
         reverseTransitionDuration: const Duration(milliseconds: 500),
         transitionsBuilder:
             (
               BuildContext context,
               Animation<double> animation,
               Animation<double> secondaryAnimation,
               Widget child,
             ) {
               Offset begin = Offset(
                 direction == SlideDirection.rightToLeft ? 1 : -1,
                 0,
               );
               Offset end = const Offset(0, 0);
               Tween<Offset> tween = Tween(begin: begin, end: end);
               CurvedAnimation curveAnimations = CurvedAnimation(
                 parent: animation,
                 curve: Curves.fastEaseInToSlowEaseOut,
               );
               return SlideTransition(
                 position: tween.animate(curveAnimations),
                 child: child,
               );
             },
       );
}