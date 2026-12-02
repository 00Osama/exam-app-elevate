sealed class ExamEvents {}

class GetAllSubjectsEvent extends ExamEvents {}
class GetSubjectsByIdEvent extends ExamEvents {
  final String id;

  GetSubjectsByIdEvent(this.id);
}
class GetExamsOnSubjectEvent extends ExamEvents{
  final String subjectId;

  GetExamsOnSubjectEvent(this.subjectId);
}