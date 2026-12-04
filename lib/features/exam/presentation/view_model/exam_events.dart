sealed class ExamEvents {}

class GetAllSubjectsEvent extends ExamEvents {}
class GetSubjectsByIdEvent extends ExamEvents {
  final String id;

  GetSubjectsByIdEvent(this.id);
}
// Sent on every change in the search field
class SearchSubjectsEvent extends ExamEvents {
  final String query;

  SearchSubjectsEvent(this.query);
}
class GetExamsOnSubjectEvent extends ExamEvents{
  final String subjectId;

  GetExamsOnSubjectEvent(this.subjectId);
}