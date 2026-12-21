import 'package:material_ui/material_ui.dart';

import 'incident_record.dart';

class BullyingCategoryInfo {
  final String id;
  final BullyingType type;
  final String title;
  final String shortSummary;
  final String definition;
  final List<String> examples;
  final List<String> warningSigns;
  final String quickAction;
  final Color accentColor;
  final IconData icon;

  const BullyingCategoryInfo({
    required this.id,
    required this.type,
    required this.title,
    required this.shortSummary,
    required this.definition,
    required this.examples,
    required this.warningSigns,
    required this.quickAction,
    required this.accentColor,
    required this.icon,
  });
}

class LegalReferenceItem {
  final String id;
  final String title;
  final String category; // 'Student Right', 'School Duty', 'Indian Law'
  final String summary;
  final String plainLanguageExplanation;
  final String officialReference;
  final String? url;

  const LegalReferenceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.plainLanguageExplanation,
    required this.officialReference,
    this.url,
  });
}

class GlossaryTerm {
  final String term;
  final String simpleMeaning;

  const GlossaryTerm({required this.term, required this.simpleMeaning});
}

class ReportingStep {
  final int stepNumber;
  final String title;
  final String summary;
  final List<String> actionTips;
  final String exampleSnippet;
  final IconData icon;

  const ReportingStep({
    required this.stepNumber,
    required this.title,
    required this.summary,
    required this.actionTips,
    required this.exampleSnippet,
    required this.icon,
  });
}

class ReportTemplate {
  final String id;
  final String title;
  final String audience;
  final String body;

  const ReportTemplate({
    required this.id,
    required this.title,
    required this.audience,
    required this.body,
  });
}

class ScenarioItem {
  final String id;
  final String title;
  final BullyingType bullyingType;
  final String situation;
  final String whyHarmful;
  final List<String> appropriateActions;
  final List<String> reportingPrepSteps;

  const ScenarioItem({
    required this.id,
    required this.title,
    required this.bullyingType,
    required this.situation,
    required this.whyHarmful,
    required this.appropriateActions,
    required this.reportingPrepSteps,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class HelplineContact {
  final String name;
  final String number;
  final String description;
  final String availability;
  final IconData icon;

  const HelplineContact({
    required this.name,
    required this.number,
    required this.description,
    required this.availability,
    required this.icon,
  });
}

class GovResourceLink {
  final String id;
  final String title;
  final String organization;
  final String description;
  final String url;

  const GovResourceLink({
    required this.id,
    required this.title,
    required this.organization,
    required this.description,
    required this.url,
  });
}

class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});
}

class HelpArticle {
  final String id;
  final String title;
  final String readTime;
  final String summary;
  final List<String> keyTakeaways;

  const HelpArticle({
    required this.id,
    required this.title,
    required this.readTime,
    required this.summary,
    required this.keyTakeaways,
  });
}
