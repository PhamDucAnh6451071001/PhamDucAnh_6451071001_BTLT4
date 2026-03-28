import '../models/interest_option.dart';

bool hasAtLeastOneInterest(List<InterestOption> interests) {
  return interests.any((option) => option.selected);
}
