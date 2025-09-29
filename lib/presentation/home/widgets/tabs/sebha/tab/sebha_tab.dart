import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami/core/reusable_components/custom_header.dart';
import 'package:islami/core/utils/asset_manager.dart';
import 'package:islami/core/utils/color_manager.dart';
import 'package:islami/core/utils/style_manager.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(AssetManager.sebhaBackground)),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              CustomHeader(),
              SizedBox(height: height * 0.05),

              Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                style: StyleManager.sebhaDoaaStyle,
              ),
              SizedBox(height: height * 0.05),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      AssetManager.sebhaHeaderLogo,
                      height: 100,
                      width: 100,
                      fit: BoxFit.contain,
                    ),
                    SvgPicture.asset(AssetManager.sebhaBodyLogo),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
