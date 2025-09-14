import 'dart:math' as math;
import 'package:challenge_flutter/components/atributes.dart';
import 'package:flutter/material.dart';

class PlayerCard extends StatelessWidget {
  final ImageProvider image;
  final double rowHeight;
  final double speed;
  final double health;
  final String name;
  final String description;
  final VoidCallback onSeeDetails;

  const PlayerCard({
    super.key,
    required this.image,
    required this.rowHeight,
    required this.speed,
    required this.health,
    required this.name,
    required this.description,
    required this.onSeeDetails,
  });

  double radians(double deg) => deg * (math.pi / 180);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: rowHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(-10, 0),
            child: Transform(
              alignment: FractionalOffset.center,
              transform:
                  Matrix4.identity()
                    ..setEntry(3, 2, 0.01)
                    ..rotateY(radians(1.5)),
              child: Container(
                height: 200,
                margin: const EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 39, 6, 75).withOpacity(0.1),
                  borderRadius: const BorderRadius.all(Radius.circular(22)),
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(-44, 0),
            child: Transform(
              alignment: FractionalOffset.center,
              transform:
                  Matrix4.identity()
                    ..setEntry(3, 2, 0.01)
                    ..rotateY(radians(8)),
              child: Container(
                height: 180,
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(
                    255,
                    162,
                    101,
                    255,
                  ).withOpacity(0.4),
                  borderRadius: const BorderRadius.all(Radius.circular(22)),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Transform.translate(
              offset: const Offset(-30, 0),
              child: Hero(
                tag: name,
                child: Image(
                  image: image,
                  width: 250,
                  height: 250,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.only(right: 70),
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AttributeWidget(
                    progress: speed,
                    child: Image.asset('assets/storm.png'),
                  ),
                  AttributeWidget(
                    progress: health,
                    child: Image.asset('assets/heart.png'),
                  ),

                  SizedBox(
                    height: 30,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color.fromARGB(255, 158, 140, 228),
                          width: 1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                      ),
                      onPressed: onSeeDetails,
                      child: const Text(
                        "See Details",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
