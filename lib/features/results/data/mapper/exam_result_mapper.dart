import '../../domain/entities/exam_result_entity.dart';
import '../../../../core/enums/question_type.dart';
import '../../../exam/domain/entities/answer_entity.dart';
import '../../../exam/domain/entities/exam_entity.dart';
import '../../../exam/domain/entities/question_entity.dart';
import '../../../exam/domain/entities/subject_entity.dart';
import '../models/answer_model.dart';
import '../models/exam_model.dart';
import '../models/exam_result_model.dart';
import '../models/question_model.dart';
import '../models/subject_model.dart';

extension ExamResultEntityMapper on ExamResultEntity {
  ExamResultModel toModel() {
    return ExamResultModel(
      attemptId: attemptId,
      submittedAt: submittedAt,
      questions: questions.map((e) => e.toModel()).toList(),
      selectedAnswers: selectedAnswers.map(
            (key, value) => MapEntry(key, value.toList()),
      ),
    );
  }
}

extension QuestionEntityMapper on QuestionEntity {
  QuestionModel toModel() {
    return QuestionModel(
      id: id,
      question: question,
      answers: answers.map((e) => e.toModel()).toList(),
      type: type.name,
      correct: correct,
      subject: subject.toModel(),
      exam: exam.toModel(),
      createdAt: createdAt,
    );
  }
}

extension AnswerEntityMapper on AnswerEntity {
  AnswerModel toModel() {
    return AnswerModel(
      answer: answer,
      key: key,
    );
  }
}

extension SubjectEntityMapper on SubjectEntity {
  SubjectModel toModel() {
    return SubjectModel(
      id: id,
      name: name,
      icon: icon,
      createdAt: createdAt,
    );
  }
}

extension ExamEntityMapper on ExamEntity {
  ExamModel toModel() {
    return ExamModel(
      id: id,
      title: title,
      duration: duration,
      subjectId: subjectId,
      numberOfQuestions: numberOfQuestions,
      active: active,
      createdAt: createdAt,
    );
  }
}


extension ExamResultModelMapper on ExamResultModel {
  ExamResultEntity toEntity() {
    return ExamResultEntity(
      questions: questions.map((e) => e.toEntity()).toList(),
      selectedAnswers: selectedAnswers.map(
            (key, value) => MapEntry(key, value.toSet()),
      ),
      attemptId: attemptId,
      submittedAt: submittedAt,
    );
  }
}

extension QuestionModelMapper on QuestionModel {
  QuestionEntity toEntity() {
    return QuestionEntity(
      id: id,
      question: question,
      answers: answers.map((e) => e.toEntity()).toList(),
      type: QuestionType.values.byName(type),
      correct: correct,
      subject: subject.toEntity(),
      exam: exam.toEntity(),
      createdAt: createdAt,
    );
  }
}

extension AnswerModelMapper on AnswerModel {
  AnswerEntity toEntity() {
    return AnswerEntity(
      answer: answer,
      key: key,
    );
  }
}

extension SubjectModelMapper on SubjectModel {
  SubjectEntity toEntity() {
    return SubjectEntity(
      id: id,
      name: name,
      icon: icon,
      createdAt: createdAt,
    );
  }
}

extension ExamModelMapper on ExamModel {
  ExamEntity toEntity() {
    return ExamEntity(
      id: id,
      title: title,
      duration: duration,
      subjectId: subjectId,
      numberOfQuestions: numberOfQuestions,
      active: active,
      createdAt: createdAt,
    );
  }
}