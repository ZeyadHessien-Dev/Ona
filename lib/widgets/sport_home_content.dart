// ========== Home Content ==========
import 'package:flutter/cupertino.dart';
import 'package:newcairo/widgets/statictis_section.dart';

import 'custom_slider.dart';
import 'custom_slider_section.dart';
import 'horizontal_images.dart';

class SportsHomeContent extends StatelessWidget {
  const SportsHomeContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: CustomSlider(),
          ),
          StatsSection(),
          const SizedBox(height: 20),
          HorizontalImages(),
          const SizedBox(height: 20),
          CustomSliderSection(),
        ],
      ),
    );
  }
}