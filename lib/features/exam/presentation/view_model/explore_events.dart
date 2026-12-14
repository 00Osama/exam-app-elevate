sealed class ExploreEvents {}


class GetAllSubjectsEvent extends ExploreEvents {}

// Sent on every change in the search field
class SearchSubjectsEvent extends ExploreEvents {
  final String query;

  SearchSubjectsEvent(this.query);
}

class GetExamsOnSubjectEvent extends ExploreEvents {
  final String subjectId;

  GetExamsOnSubjectEvent(this.subjectId);
}
