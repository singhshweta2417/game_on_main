import 'package:game_on/main.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:flutter/material.dart';
import 'package:game_on/res/view_model/banner_view_model.dart';
import 'package:provider/provider.dart';

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key});

  @override
  CarouselWithIndicatorState createState() => CarouselWithIndicatorState();
}

class CarouselWithIndicatorState extends State<SliderWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<BannerViewModel>(context,listen:false).bannerApi(context);
    });
  }

  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();


  @override
  Widget build(BuildContext context) {
    final sliderData = Provider.of<BannerViewModel>(context).bannerModel;
    return SizedBox(
      height: 180,
      child: Column(
        children: [
          const SizedBox(height: 5),
          CarouselSlider(
            items: (sliderData.data?.data ?? [])
                .map((item) => Container(
                      width: width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                              image: NetworkImage(item.image.toString()),
                              fit: BoxFit.fill)),
                    ))
                .toList(),
            carouselController: _controller,
            options: CarouselOptions(
              height: 150,
              viewportFraction: 0.9,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
          if(sliderData.data?.data!=null&& sliderData.data!.data!.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: sliderData.data!.data!.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _controller.animateToPage(entry.key),
                child: Container(
                  width: 8.0,
                  height: 8.0,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 4.0,
                  ),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (Theme.of(context).brightness == Brightness.dark
                            ? AppColors.whiteColor
                            : AppColors.whiteColor)
                        .withOpacity(_current == entry.key ? 0.9 : 0.4),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
