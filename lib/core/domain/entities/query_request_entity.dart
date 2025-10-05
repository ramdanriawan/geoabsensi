class QueryRequestDatatableEntity {
  final int start; // Indicates the starting row number
  final int limit; // Indicates the number of data entries to retrieve
  final String? searchQuery; // Optional search query
  final String? sortBy; // Field name to sort the data
  final bool isAscending; // Sorting order (ascending/descending)
  final Map<String, dynamic>? filters; // Additional filters

  QueryRequestDatatableEntity({
    required this.start,
    required this.limit,
    this.searchQuery,
    this.sortBy,
    this.isAscending = true,
    this.filters,
  });

  // Convert to Map for API request purposes
  Map<String, dynamic> toMap() {
    return {
      "search[value]": searchQuery ?? "",
      "start": start.toString(),
      "length": limit.toString(),
      "order[0][column]": sortBy ?? "id",
      "order[0][dir]": isAscending ? "asc" : "desc",
      if (filters?.isNotEmpty == true) ...filters!,
    };

    return {
      'start': start,
      'limit': limit,
      'searchQuery': searchQuery,
      'sortBy': sortBy,
      'ascending': isAscending,
      'filters': filters,
    };
  }
}
