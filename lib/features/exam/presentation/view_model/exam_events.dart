sealed class ExamEvents {}

class GetAllSubjectsEvent extends ExamEvents {}

// Sent on every change in the search field
class SearchSubjectsEvent extends ExamEvents {
  final String query;

  SearchSubjectsEvent(this.query);
}
