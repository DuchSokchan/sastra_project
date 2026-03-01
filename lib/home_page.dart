import 'package:flutter/material.dart';
import 'package:sastra_app/widget/card_home_widget.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(body: Column(children: [_buildBody])),
    );
  }
   final List<String> _slideRowtitle = [
    'Academic success',
    'Academic excellence',
    'Academic achievement',
    'Academic excellence',
    'Academic achievement',
  ];

  Widget get _buildBody {
    return Column(
      children: [
        CardHomeWidget(
          name: 'Sokchan',
          urlImage: ('assets/images/profile.jpg'),
          slideRowtitle: _slideRowtitle,
        ),
      ],
    );
  }
}
