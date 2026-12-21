class ChecklistItem {
  final String id;
  final int stepNumber;
  final String title;
  final String guidedQuestion;
  final String instruction;
  final String nextStepHint;
  final bool isCompleted;

  const ChecklistItem({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.guidedQuestion,
    required this.instruction,
    required this.nextStepHint,
    this.isCompleted = false,
  });

  ChecklistItem copyWith({bool? isCompleted}) {
    return ChecklistItem(
      id: id,
      stepNumber: stepNumber,
      title: title,
      guidedQuestion: guidedQuestion,
      instruction: instruction,
      nextStepHint: nextStepHint,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
