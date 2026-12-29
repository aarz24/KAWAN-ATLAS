import 'package:flutter/material.dart';
import 'package:kawan_domain/kawan_domain.dart';

class DemoMap extends StatelessWidget {
  const DemoMap({super.key, required this.events, required this.onSelect});
  final List<DemoEvent> events;
  final ValueChanged<String> onSelect;
  @override
  Widget build(BuildContext context) {
    final markers = <(double, double), List<DemoEvent>>{};
    for (final event in events) {
      markers.putIfAbsent((event.x, event.y), () => []).add(event);
    }
    return SizedBox(
      height: 250,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: LayoutBuilder(
          builder: (context, box) => Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _NeighborhoodPainter()),
              ),
              for (final marker in markers.entries)
                Positioned(
                  left: box.maxWidth * marker.key.$1 - 24,
                  top: 220 * marker.key.$2 - 24,
                  child: marker.value.length == 1
                      ? IconButton.filledTonal(
                          tooltip: marker.value.single.title,
                          onPressed: () => onSelect(marker.value.single.id),
                          icon: const Icon(Icons.place_outlined),
                        )
                      : PopupMenuButton<String>(
                          tooltip: marker.value.first.venue,
                          onSelected: onSelect,
                          itemBuilder: (context) => [
                            for (final event in marker.value)
                              PopupMenuItem(
                                value: event.id,
                                child: Text(event.title),
                              ),
                          ],
                          icon: Badge(
                            label: Text('${marker.value.length}'),
                            child: const Icon(Icons.place_outlined),
                          ),
                        ),
                ),
              const Positioned(
                bottom: 8,
                right: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Text(
                      'Original synthetic map · Kawan Atlas',
                      style: TextStyle(fontSize: 10, color: Color(0xff102630)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NeighborhoodPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(const Color(0xffe0efec), BlendMode.src);
    final water = Paint()
      ..color = const Color(0xffb3dbe3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 40;
    final path = Path()
      ..moveTo(0, size.height * .8)
      ..cubicTo(
        size.width * .25,
        size.height * .85,
        size.width * .5,
        size.height * .4,
        size.width,
        size.height * .58,
      );
    canvas.drawPath(path, water);
    final street = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;
    for (final fraction in [.18, .43, .72]) {
      canvas.drawLine(
        Offset(size.width * fraction, 0),
        Offset(size.width * (fraction + .11), size.height),
        street,
      );
    }
    for (final fraction in [.20, .50, .90]) {
      canvas.drawLine(
        Offset(0, size.height * fraction),
        Offset(size.width, size.height * (fraction - .13)),
        street,
      );
    }
    final park = Paint()..color = const Color(0xffb9ddba);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * .45, size.height * .07, 72, 40),
        const Radius.circular(16),
      ),
      park,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
