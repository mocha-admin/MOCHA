import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

typedef FirestoreItemBuilder =
    Widget Function(
      BuildContext context,
      DocumentSnapshot<Map<String, dynamic>> doc,
      int index,
    );

/// Infinite scroll list backed by Firestore pagination (startAfterDocument).
class PagedListView extends StatefulWidget {
  const PagedListView({
    super.key,
    required this.query,
    required this.itemBuilder,
    this.pageSize = 20,
    this.separatorBuilder,
    this.padding,
    this.emptyText = '데이터가 없습니다.',
  });

  final Query<Map<String, dynamic>> query;
  final FirestoreItemBuilder itemBuilder;
  final IndexedWidgetBuilder? separatorBuilder;
  final EdgeInsetsGeometry? padding;
  final int pageSize;
  final String emptyText;

  @override
  State<PagedListView> createState() => _PagedListViewState();
}

class _PagedListViewState extends State<PagedListView> {
  final List<DocumentSnapshot<Map<String, dynamic>>> _items = [];
  bool _loading = false;
  bool _hasMore = true;
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(_onScroll);
    _fetchMore();
  }

  void _onScroll() {
    if (!_controller.hasClients || _loading || !_hasMore) return;
    final pos = _controller.position;
    if (pos.pixels > pos.maxScrollExtent - 400) {
      _fetchMore();
    }
  }

  Future<void> _fetchMore() async {
    if (_loading || !_hasMore) return;
    setState(() => _loading = true);
    try {
      Query<Map<String, dynamic>> q = widget.query.limit(widget.pageSize);
      if (_items.isNotEmpty) {
        q = q.startAfterDocument(_items.last);
      }
      final snap = await q.get();
      if (snap.docs.isEmpty) {
        _hasMore = false;
      } else {
        _items.addAll(snap.docs);
      }
    } catch (e) {
      // You can show error UI if desired.
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty && _loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_items.isEmpty) {
      return Center(child: Text(widget.emptyText));
    }
    final sep = widget.separatorBuilder;
    if (sep == null) {
      return ListView.builder(
        controller: _controller,
        padding: widget.padding,
        itemCount: _items.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, i) {
          if (i >= _items.length) {
            _fetchMore();
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return widget.itemBuilder(context, _items[i], i);
        },
      );
    } else {
      return ListView.separated(
        controller: _controller,
        padding: widget.padding,
        itemCount: _items.length + (_hasMore ? 1 : 0),
        separatorBuilder: sep,
        itemBuilder: (context, i) {
          if (i >= _items.length) {
            _fetchMore();
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return widget.itemBuilder(context, _items[i], i);
        },
      );
    }
  }
}
