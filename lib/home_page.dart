import 'package:flutter/material.dart';
import 'package:sastra_project/widget/card_home_widget.dart';
import 'package:sastra_project/widget/date_time_line_widget.dart';
import 'package:sastra_project/widget/schedule_card_widget.dart';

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
          // need add isUrlNetwork
          // urlImage: ('assets/images/profile.jpg'),
          // isUrlNetwork: false,

          // default image is true
          urlImage:
              ('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=870&q=80'),

          slideRowtitle: _slideRowtitle,
        ),

        DateTimeLineWidget(
          initialDate: DateTime.now(),
          onDateChange: (value) {
            print(value);
          },
        ),
        ScheduleCardWidget(),
      ],
    );
  }
}
