import 'dart:developer';

import 'package:fixon/core/models/pagination_response.dart';
import 'package:fixon/core/widgets/CustomEmptyListWidget.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';

import 'package:skeletonizer/skeletonizer.dart';

class CustomPagination<T> extends StatefulWidget {
  const CustomPagination({
    super.key,
    required this.itemBuilder,
    required this.onLoadPage,
    this.scrollThreshold = 0.3,
    this.dummyModel,
    this.controller,
    this.listType = ListType.horizontal,
    this.emptyStateTitle,
    this.emptyStateMessage,
    this.emptyStateWidget,
    this.reverse = false,
    this.shrinkWrap,
  });
  final Widget Function(T? item) itemBuilder;
  final Future<PaginationResponse<T>?> Function(int? page) onLoadPage;
  final T? dummyModel;
  final double scrollThreshold;
  final CustomPaginationController<T>? controller;
  final ListType? listType;
  final String? emptyStateTitle;
  final String? emptyStateMessage;
  final Widget? emptyStateWidget;
  final bool reverse;
  final bool? shrinkWrap;
  @override
  State<CustomPagination<T>> createState() => _CustomPaginationState<T>();
}

class _CustomPaginationState<T> extends State<CustomPagination<T>> {
  late ScrollController _scrollController;
  final List<T> _items = [];
  int? _nextPage;
  bool? _hasNext;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
    widget.controller?.attach(
      onRefresh: _loadInitialData,
      onModifyList: _modifyItems,
    );
  }

  void _modifyItems(List<T> Function(List<T>) modifier) {
    if (!mounted) return;
    setState(() {
      final newList = modifier(_items);
      _items
        ..clear()
        ..addAll(newList);

      // Recalculate pagination if needed
      if (_items.isEmpty) {
        _nextPage = null;
        _hasNext = false;
      }
    });
  }

  void _loadInitialData() {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null; // Clear any previous error
    });
    _items.clear();
    widget
        .onLoadPage(null)
        .then((value) {
          if (!mounted) return;
          if (value != null) {
            _items.addAll(value.data);
            _nextPage = value.pagination.currentPage + 1;
            _hasNext = value.pagination.hasMorePages;
          }
          _isLoading = false;
          _error = null; // Clear error on success
          setState(() {});
        })
        .catchError((error) {
          if (!mounted) return;
          _isLoading = false;
          _error = error.toString(); // Store error message
          setState(() {});
        });
  }

  void _onScroll() {
    if (_isLoading || _hasNext == false) return;
    final maxScrollExtent = _scrollController.position.maxScrollExtent;
    final currentPixels = _scrollController.position.pixels;
    final threshold =
        maxScrollExtent - (maxScrollExtent * widget.scrollThreshold);
    if (currentPixels >= threshold) {
      _loadNextPage();
    }
  }

  void _loadNextPage() {
    if (_isLoading || _hasNext == false || !mounted) return;
    setState(() {
      _isLoading = true;
    });
    widget
        .onLoadPage(_nextPage)
        .then((value) {
          if (!mounted) return;
          if (value != null) {
            _items.addAll(value.data);
            _nextPage = value.pagination.currentPage + 1;
            _hasNext = value.pagination.hasMorePages;
          }
          _isLoading = false;
          setState(() {});
        })
        .catchError((error) {
          if (!mounted) return;
          _isLoading = false;
          setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
    log("isLoading: $_isLoading");
    // Show error widget if there's an error and no items (initial load error)
    if (_error != null && _items.isEmpty && !_isLoading) {
      return RefreshIndicator(
        onRefresh: () async {
          _loadInitialData();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: _buildErrorWidget(context),
        ),
      );
    }
    // Show empty state if no items, no error, and not loading
    if (_items.isEmpty && _error == null && !_isLoading) {
      return RefreshIndicator(
        onRefresh: () async {
          _loadInitialData();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: widget.emptyStateWidget ?? _buildEmptyStateWidget(context),
        ),
      );
    }
    return Skeletonizer(
      enabled: _isLoading && _items.isEmpty,
      child: widget.listType == ListType.vertical
          ? _buildLinearList()
          : _buildGridList(),
    );
  }

  GridView _buildGridList() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      controller: _scrollController,
      itemCount: _itemCount(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        if (index >= _items.length) {
          return _buildDefaultLoadingItem();
        }
        return widget.itemBuilder(_items[index]);
      },
    );
  }

  ListView _buildLinearList() {
    return ListView.builder(
      shrinkWrap: widget.shrinkWrap ?? false,
      padding: const EdgeInsets.symmetric(vertical: 16),
      controller: _scrollController,
      itemCount: _itemCount(),
      reverse: widget.reverse,
      itemBuilder: (context, index) {
        if (index >= _items.length) {
          return _buildDefaultLoadingItem();
        }
        return widget.itemBuilder(_items[index]);
      },
    );
  }

  Widget _buildErrorWidget(BuildContext context) {
    return CustomErrorWidget(
      errorMessage: _error,
      onRetry: () {
        _loadInitialData();
      },
    );
  }

  Widget _buildEmptyStateWidget(BuildContext context) {
    return CustomEmptyListWidget(
      emptyStateTitle: widget.emptyStateTitle,
      emptyStateMessage: widget.emptyStateMessage,
    );
  }

  int _itemCount() {
    if (_items.isEmpty) {
      return 10;
    }
    return _items.length + (_isLoading ? 3 : 0);
  }

  Widget _buildDefaultLoadingItem() {
    return Skeletonizer(
      enabled: true,
      child: widget.itemBuilder(widget.dummyModel),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

class CustomPaginationController<T> {
  void Function()? _onRefresh;
  void Function(List<T> Function(List<T>))? _onModifyList;

  void attach({
    required void Function() onRefresh,
    required void Function(List<T> Function(List<T>)) onModifyList,
  }) {
    _onRefresh = onRefresh;
    _onModifyList = onModifyList;
  }

  void refresh() {
    _onRefresh?.call();
  }

  void modify(List<T> Function(List<T>) callback) {
    _onModifyList?.call(callback);
  }
}


enum ListType { horizontal, grid, vertical }
