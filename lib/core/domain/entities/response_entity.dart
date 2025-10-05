
class ResponseAdapterEntity<T> {
  final bool success;
  final String? message;

  final int? pageTotal;
  final int? recordsTotal;
  final int? recordsFiltered;

  final T? data;

  ResponseAdapterEntity({
    required this.success,
    this.message,

    this.pageTotal,
    this.recordsTotal,
    this.recordsFiltered,

    this.data,
  });

  // Getter to check if there is data
  bool get hasData => data != null;

}
