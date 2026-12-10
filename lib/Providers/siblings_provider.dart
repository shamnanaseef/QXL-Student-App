import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';

final siblingsProvider =
    NotifierProvider<SiblingsNotifier, List<Siblings>>(
        SiblingsNotifier.new);

class SiblingsNotifier extends Notifier<List<Siblings>> {
  @override
  List<Siblings> build() => [];

  void setSiblings(List<Siblings> data) {
    state = data;
  }
}