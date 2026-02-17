import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_gradient_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';

class Banners extends StatefulWidget {
  const Banners({super.key, required this.banners, this.height});
  final List<String> banners;
  final double? height;
  @override
  State<Banners> createState() => _BannersState();
}

class _BannersState extends State<Banners> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    // Don't render carousel if no banners
    if (widget.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.responsiveWidth(0)),
      child: Column(
        children: [
          Stack(
            alignment: AlignmentGeometry.bottomCenter,
            children: [
              CarouselSlider(
                items: widget.banners.map((b) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: context.width,
                      height: context.responsiveHeight(widget.height ?? 140),
                      child: GestureDetector(
                        onTap: () {
                          // if (b.url != null) {
                          //   launchUrl(Uri.parse(b.url!));
                          // }
                        },
                        child: CustomImage(
                          image: b,
                          fit: BoxFit.cover,
                          height: context.responsiveHeight(
                            widget.height ?? 140,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: context.responsiveHeight(widget.height ?? 140),
                  autoPlay: true,
                  enlargeFactor: 0.3,
                  autoPlayAnimationDuration: const Duration(seconds: 2),
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  enableInfiniteScroll: widget.banners.length > 1,
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),
              if (widget.banners.length > 1)
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: context.responsiveHeight(6),
                      child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: context.responsiveHeight(8),
                            width: context.responsiveHeight(
                              currentIndex == index ? 35 : 25,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: currentIndex == index
                                  ? ColorManager.primary
                                  : Colors.grey.shade200,
                            ),
                          ),
                        ),
                        itemCount: widget.banners.length,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
