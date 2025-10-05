import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dartz/dartz.dart' as dartz;
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingWidget.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

class CustomCarouselSliderFutureController<T> {
  List<T> items = <T>[];
  var scrollController = ScrollController();
  int currentPage = 0;
  int pageTotal = 10;
  bool isLoadMoreButtonClicked = false;
}

class CustomCaraouselsliderFuture<T> extends StatefulWidget {
  final Widget? Function(dynamic item) onItem;
  double? height = 250;
  Future<dartz.Either<ResponseModel<InputErrorModel>, ResponseModel<List<T>>>>?
      firstData;

  CustomCaraouselsliderFuture({
    super.key,
    required this.onItem,
    this.height,
    required this.firstData,
  });

  @override
  State<CustomCaraouselsliderFuture> createState() =>
      _CustomCaraouselsliderFutureState<T>();
}

class _CustomCaraouselsliderFutureState<T>
    extends State<CustomCaraouselsliderFuture> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _timer;
  final Duration _duration = Duration(milliseconds: 500);
  final Curve _curve = Curves.easeInOut;
  bool isLoaded = false;

  get buttonCarouselController => null;
  var controller = Get.put(CustomCarouselSliderFutureController<T>());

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

      if (_currentPage < controller.items.length) {
        _currentPage++;
      } else {
        _currentPage = 0; // Reset ke halaman pertama
      }

      if (_controller.hasClients) {
        _controller.animateToPage(
          _currentPage,
          duration: _duration,
          curve: Curves.easeInOut,
        );
      }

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
    return controller.items.isEmpty
        ? FutureBuilder(
            future: widget.firstData,
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  snapshot.connectionState == ConnectionState.done) {
                return snapshot.data!.fold((ifLeft) {
                  return Text(
                    ifLeft.data!.getErrorsString(),
                    style: AppTextStyles.bodyMediumRegular,
                  );
                }, (ifRight) {
                  controller.items.addAll(ifRight.data as List<T>);

                  controller.currentPage = 0;
                  controller.pageTotal = ifRight.pageTotal!;
                  isLoaded = true;

                  if (ifRight.data!.isEmpty) {
                    return SizedBox.shrink();
                  }

                  return buildItem();
                });
              }

              return CustomLoadingWidget(visibility: true);
            },
          )
        : buildItem();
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

                setState(() {});
              },
              itemCount: controller.items.length,
              itemBuilder: (context, index) {
                var item = controller.items[index];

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
                  child: widget.onItem(item),
                );
              }),
        ),
        SizedBox(
          width: MediaQuery.of(Get.context!).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: controller.items.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () async {
                  await _controller.animateToPage(entry.key,
                      duration: _duration, curve: _curve);
                  _currentPage = entry.key;

                  setState(() {});
                },
                child: Container(
                  width: Sizing.w12px,
                  height: Sizing.h12px,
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
