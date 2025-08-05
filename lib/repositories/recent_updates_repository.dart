import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class RecentUpdatesRepository {
  const RecentUpdatesRepository();

  Future<Response> fetchRecentUpdates({
    required BuildContext context,
  });
}
