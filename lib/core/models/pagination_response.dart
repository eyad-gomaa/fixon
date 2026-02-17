
class PaginationResponse<T> {
  final List<T> data;
  final Pagination pagination;

  PaginationResponse({required this.data, required this.pagination});

  factory PaginationResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonItem,
  ) {
    return PaginationResponse(
      data: (json['data'] as List)
          .map((e) => fromJsonItem(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(json['paginate']),
    );
  }
}


class Pagination {
  int count;
  int total;
  int perPage;
  String? nextPageUrl;
  String? prevPageUrl;
  int currentPage;
  int lastPage;
  dynamic firstItem;
  bool hasPages;
  bool hasMorePages;
  dynamic lastItem;
  String? firstPageUrl;
  dynamic from;
  String? lastPageUrl;
  List<Link> links;
  String? path;
  dynamic to;

  Pagination({
    required this.count,
    required this.total,
    required this.perPage,
    this.nextPageUrl,
    this.prevPageUrl,
    required this.currentPage,
    required this.lastPage,
    this.firstItem,
    required this.hasPages,
    required this.hasMorePages,
    this.lastItem,
    this.firstPageUrl,
    this.from,
    this.lastPageUrl,
    required this.links,
    this.path,
    this.to,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      count: json['count'] ?? 0,
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 0,
      nextPageUrl: json['next_page_url'],
      prevPageUrl: json['prev_page_url'],
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      firstItem: json['first_item'],
      hasPages: json['has_pages'] ?? false,
      hasMorePages: json['has_more_pages'] ?? false,
      lastItem: json['last_item'],
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPageUrl: json['last_page_url'],
      links: json['links'] != null
          ? (json['links'] as List).map((e) => Link.fromJson(e)).toList()
          : [],
      path: json['path'],
      to: json['to'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'total': total,
      'per_page': perPage,
      'next_page_url': nextPageUrl,
      'prev_page_url': prevPageUrl,
      'current_page': currentPage,
      'last_page': lastPage,
      'first_item': firstItem,
      'has_pages': hasPages,
      'has_more_pages': hasMorePages,
      'last_item': lastItem,
      'first_page_url': firstPageUrl,
      'from': from,
      'last_page_url': lastPageUrl,
      'links': links.map((e) => e.toJson()).toList(),
      'path': path,
      'to': to,
    };
  }
}

class Link {
  dynamic url;
  String? label;
  dynamic page;
  bool active;

  Link({this.url, this.label, this.page, this.active = false});

  factory Link.fromJson(Map<String, dynamic> json) {
    return Link(
      url: json['url'],
      label: json['label'],
      page: json['page'],
      active: json['active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'url': url, 'label': label, 'page': page, 'active': active};
  }
}
