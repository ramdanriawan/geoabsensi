import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

class CustomCarouselSliderController<T> extends GetxController {
  var scrollController = ScrollController();
  int currentPage = 0;
  int pageTotal = 10;
  bool isLoadMoreButtonClicked = false;
}

class CustomCaraouselslider<T> extends StatefulWidget {
  final Widget? Function(dynamic item) onItem;
  double? height = 250;
  List<T> items;

  CustomCaraouselslider({
    super.key,
    required this.onItem,
    this.height,
    required this.items,
  });

  @override
  State<CustomCaraouselslider> createState() =>
      _CustomCaraouselsliderState<T>();
}

class _CustomCaraouselsliderState<T>
    extends State<CustomCaraouselslider> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _timer;
  final Duration _duration = Duration(milliseconds: 500);
  final Curve _curve = Curves.easeInOut;
  bool isLoaded = false;

  get buttonCarouselController => null;
  var controller = Get.put(CustomCarouselSliderController<T>());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Timer untuk auto slide
    startTimer();
  }

  startTimer() {
    _timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (!isLoaded) {
        return;
      }

      if (_currentPage < widget.items.length) {
        _currentPage++;
      } else {
        _currentPage = 0; // Reset ke halaman pertama
      }
      _controller.animateToPage(
        _currentPage,
        duration: _duration,
        curve: Curves.easeInOut,
      );

      setState(() {});
    });
  }

  @override
  void dispose() {
    stopTimer(); // Hentikan timer saat widget di dispose
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return buildItem();
  }

  Column buildItem() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.all(
            Sizing.a10px,
          ),
          height: widget.height ?? 250.0.h,
          child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) {
                _currentPage = index;

                setState(() {

                });
              },

              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                var item = widget.items[index];

                return GestureDetector(
                  onTapDown: (tapDownDetails) {
                    stopTimer();
                  },
                  onLongPress: () {
                    stopTimer();
                  },
                  onTapCancel: () {
                    startTimer();
                  },
                  onLongPressEnd: (longPressEndDetails) {
                    startTimer();
                  },
                  onTapUp: (tapUpDetails) {
                    startTimer();
                  },
                  child: widget.onItem(item as T),
                );
              }),
        ),
        SizedBox(
          width: MediaQuery.of(Get.context!).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.items.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () async {
                  await _controller.animateToPage(entry.key,
                      duration: _duration, curve: _curve);
                  _currentPage = entry.key;

                  setState(() {});
                },
                child: Container(
                  width: 12.0,
                  height: 12.0,
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (Theme.of(Get.context!).brightness ==
                                  Brightness.dark
                              ? Colors.white
                              : Colors.black)
                          .withOpacity(_currentPage == entry.key ? 0.9 : 0.4)),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void stopTimer() => _timer?.cancel();
}
