import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingWidget.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

import '../domain/models/response_model.dart';

class CustomListViewAndLoadMoreFutureController<T> extends GetxController {
  RxList<T> items = RxList<T>([]);
  var scrollController = ScrollController();
  int currentPage = 0;
  int pageTotal = 10;
  bool isLoadMoreButtonClicked = false;
}

class CustomListViewAndLoadMoreFuture<T> extends StatefulWidget {
  Function(dynamic item, int index) onItem;
  late Future<
          dartz.Either<ResponseModel<InputErrorModel>, ResponseModel<List<T>>>>
      firstData;
  late Future<
          dartz.Either<ResponseModel<InputErrorModel>, ResponseModel<List<T>>>>
      Function() loadMoreData;
  final bool showLoadMoreButton;
  late Axis? scrollDirection = Axis.vertical;

  Function(int currentPage)? onCurrentPage;
  Function(int onLastPage)? onLastPage;

  Widget? loadingWidget = CircularProgressIndicator();

  bool? autoReloadWidget;

  int maxPage;

  CustomListViewAndLoadMoreFuture({
    super.key,
    required this.onItem,
    required this.firstData,
    required this.loadMoreData,
    this.onCurrentPage,
    this.onLastPage,
    this.loadingWidget,
    this.scrollDirection,
    this.showLoadMoreButton = true,
    this.autoReloadWidget = false,
    this.maxPage = 2,
  });

  @override
  State<CustomListViewAndLoadMoreFuture> createState() =>
      _CustomListViewAndLoadMoreFutureState<T>();
}

class _CustomListViewAndLoadMoreFutureState<T>
    extends State<CustomListViewAndLoadMoreFuture> {
  var controller = Get.put(CustomListViewAndLoadMoreFutureController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      if (widget.autoReloadWidget == true) {
        Get.delete<CustomListViewAndLoadMoreFutureController>();
        Get.put(CustomListViewAndLoadMoreFutureController());
      }
    });

    controller.scrollController.addListener(() {
      if (controller.scrollController.position.pixels >=
              controller.scrollController.position.maxScrollExtent &&
          controller.items.isNotEmpty) {
        loadMoreItems();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: controller.items.isEmpty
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

                    controller.currentPage += 1;
                    controller.pageTotal = ifRight.pageTotal!;

                    return buildListViewBuilderWidget();
                  });
                }

                return getLoadingWidget();
              })
          : buildListViewBuilderWidget(),
    );
  }

  Widget getLoadingWidget() {
    return CustomLoadingWidget(
        visibility: controller.currentPage < controller.pageTotal);
  }

  Widget getLoadMoreWidget() {
    if (controller.isLoadMoreButtonClicked) {
      return getLoadingWidget();
    }

    return Visibility(
      visible: controller.currentPage < controller.pageTotal &&
          widget.showLoadMoreButton && controller.currentPage < widget.maxPage,
      child: Column(
        children: [
          OutlinedButton(
              onPressed: loadMoreItems,
              child: Text(
                "load_more".tr,
                style: AppTextStyles.bodyMediumRegular,
              )),
        ],
      ),
    );
  }

  Obx buildListViewBuilderWidget() {
    return Obx(
      () {
        if (controller.items.isEmpty) {
          return Text(
            "no_data".tr,
            style: AppTextStyles.bodyMediumRegular,
          );
        }

        return NotificationListener<ScrollEndNotification>(
          onNotification: (isScrollEnd) {
            return true;
          },
          child: ListView.builder(
              controller: controller.scrollController,
              itemCount: controller.items.length + 1,
              shrinkWrap: true,
              primary: false,
              itemBuilder: (context, index) {
                if (index == controller.items.length) {
                  return getLoadMoreWidget();
                }

                var item = controller.items[index];

                return widget.onItem(item as T, index);
              }),
        );
      },
    );
  }

  void loadMoreItems() {
    controller.isLoadMoreButtonClicked = true;

    setState(() {});

    widget.loadMoreData().then((loadMoreItems) {
      loadMoreItems.fold((ifLeft) {
        controller.currentPage += 1;
        controller.isLoadMoreButtonClicked = false;
        controller.pageTotal = ifLeft.pageTotal!;

        setState(() {});
      }, (ifRight) {
        controller.items.addAll(ifRight.data! as List<T>);

        controller.currentPage += 1;
        controller.isLoadMoreButtonClicked = false;
        controller.pageTotal = ifRight.pageTotal!;

        setState(() {});
      });
    });
  }
}
