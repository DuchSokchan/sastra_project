import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardHomeWidget extends StatefulWidget {
  final String name;
  final String urlImage;
  final bool? isUrlNetwork;
  final List slideRowtitle;

  const CardHomeWidget({
    super.key,
    required this.name,
    required this.urlImage,
    this.isUrlNetwork = true,
    required this.slideRowtitle,
  });

  @override
  State<CardHomeWidget> createState() => _CardHomeWidgetState();
}

class _CardHomeWidgetState extends State<CardHomeWidget> {
  // List of IconData
  final List<IconData> _slidRowIcons = [
    Icons.verified,
    Icons.home,
    Icons.people,
    Icons.home,
    Icons.home,
    Icons.search,
    Icons.settings,
  ];
  // list of Color
  final List<Color> _slidRowColor = [
    Colors.blue,
    const Color(0xFFFD5F5F),
    const Color.fromARGB(255, 59, 84, 194),
    const Color(0xFFDF3B7A),
    Colors.white,
  ];

  // _buttomCartTitle
  final List<String> _buttomCartTitle = ['Letter', 'Grade', 'GPA'];

  @override
  Widget build(BuildContext context) {
    return _buildCard;
  }

  Widget get _buildCard => Column(
    children: [
      SizedBox(height: 20),
      Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            margin: const EdgeInsets.all(20),
            width: double.infinity,
            height: 350,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xFF0071A5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Column(
                  spacing: 10,
                  children: [
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFFBFB),
                      ),
                    ),
                    Text(
                      '9th Grade',
                      style: GoogleFonts.battambang(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFFBFB),
                      ),
                    ),
                    _buildSliderRow,
                    _buttomCard,
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(255, 231, 220, 59),
                image: DecorationImage(
                  image: widget.isUrlNetwork == true
                      ? NetworkImage(widget.urlImage)
                      : AssetImage(widget.urlImage),
                  fit: BoxFit.cover,
                ),
                border: Border.all(
                  color: const Color.fromARGB(255, 255, 244, 244),
                  width: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );

  Widget get _buildSliderRow => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: List.generate(
        5,
        (index) => Container(
          margin: const EdgeInsets.only(right: 5, left: 15),
          // Contain of Slider
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFFFFFDF2),
          ),
          child: Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xFFFFFDF1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(_slidRowColor[index].value),
                  ),
                  child: Icon(
                    _slidRowIcons[index],
                    size: 15,
                    color: Colors.white,
                  ),
                ),
                Text(
                  widget.slideRowtitle[index],
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget get _buttomCard => Container(
    padding: EdgeInsets.all(25),
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: const Color(0xFF005C86),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(
        3,
        (index) => Expanded(
          child: Container(
            padding: EdgeInsets.all(10),
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withValues(alpha: 0.7),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 5,
              children: [
                Text("A", style: TextStyle(color: const Color(0xFF4D1A1A))),
                Text(
                  _buttomCartTitle[index],
                  style: TextStyle(color: const Color(0xFFE24B4B)),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
