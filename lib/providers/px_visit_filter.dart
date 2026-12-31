import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/core/api/visit_filter_api.dart';
import 'package:one/models/visits/visit.dart';
import 'package:one/models/visits/visits_filter.dart';
import 'package:one/providers/px_auth.dart';
import 'package:provider/provider.dart';

class PxVisitFilter extends ChangeNotifier {
  final VisitFilterApi api;
  final BuildContext context;

  PxVisitFilter({required this.api, required this.context}) {
    _fetchConcisedVisitsOfDateRange();
  }

  ApiResult<VisitExpanded>? _expandedSingleVisit;
  ApiResult<VisitExpanded>? get expandedSingleVisit => _expandedSingleVisit;

  /// Raw result of the date-range query. Role scoping and the selected filter
  /// are applied when deriving [filteredConcisedVisits], so role data (auth and
  /// app constants) is always read after it is ready.
  ApiResult<List<VisitExpanded>>? _result;
  ApiResult<List<VisitExpanded>>? get result => _result;

  List<VisitExpanded> get filteredConcisedVisits {
    final result = _result;
    if (result is! ApiDataResult<List<VisitExpanded>>) {
      return const <VisitExpanded>[];
    }

    final auth = context.read<PxAuth>();
    final canSeeAll =
        auth.isLoggedInUserSuperAdmin() || auth.isUserNotDoctor;
    final scopedVisits = canSeeAll
        ? result.data
        : result.data.where((e) => e.doc_id == auth.doc_id).toList();

    return switch (_filter) {
      VisitsFilter.no_filter => scopedVisits,
      VisitsFilter.by_doctor => _filterByDoctor(scopedVisits, _filterId),
      VisitsFilter.by_clinic => _filterByClinic(scopedVisits, _filterId),
      VisitsFilter.by_referral =>
        _filterByReferral(scopedVisits, _filterId),
    };
  }

  final _now = DateTime.now();

  late DateTime _from = DateTime(_now.year, _now.month, 1);
  DateTime get from => _from;

  late DateTime _to = DateTime(_now.year, _now.month + 1, 1);
  DateTime get to => _to;

  String get formattedFrom => DateFormat('yyyy-MM-dd', 'en').format(from);
  String get formattedTo =>
      DateFormat('yyyy-MM-dd', 'en').format(to.copyWith(day: to.day + 1));

  Future<void> _fetchConcisedVisitsOfDateRange() async {
    _result = await api.fetctVisitsOfDateRange(
      from: formattedFrom,
      to: formattedTo,
    );
    notifyListeners();
  }

  Future<void> retry() async => await _fetchConcisedVisitsOfDateRange();

  Future<void> changeDate({
    required DateTime from,
    required DateTime to,
  }) async {
    _from = from;
    _to = to;
    notifyListeners();
    await _fetchConcisedVisitsOfDateRange();
  }

  Future<void> fetchOneExpandedVisit(String visit_id) async {
    _expandedSingleVisit = await api.fetchOneExpandedVisit(visit_id);
    notifyListeners();
  }

  Future<void> nullifyExpandedVisit() async {
    _expandedSingleVisit = null;
    notifyListeners();
  }

  VisitsFilter _filter = VisitsFilter.no_filter;
  VisitsFilter get filter => _filter;

  String _filterId = '';
  String get filterId => _filterId;

  List<VisitExpanded> _filterByDoctor(
    List<VisitExpanded> data,
    String doc_id,
  ) {
    return data.where((e) => e.doc_id == doc_id).toList();
  }

  List<VisitExpanded> _filterByReferral(
    List<VisitExpanded> data,
    String referral_id,
  ) {
    return data.where((e) => e.referral_id == referral_id).toList();
  }

  List<VisitExpanded> _filterByClinic(
    List<VisitExpanded> data,
    String clinic_id,
  ) {
    return data.where((e) => e.clinic_id == clinic_id).toList();
  }

  void filterVisits(VisitsFilter value, String id) {
    _filter = value;
    _filterId = id;
    notifyListeners();
  }
}
