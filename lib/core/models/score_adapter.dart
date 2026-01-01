import 'package:hive/hive.dart';
import 'score.dart';

class QuizScoreAdapter extends TypeAdapter<QuizScore> {
  @override
  final int typeId = 1;

  @override
  QuizScore read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      final fieldId = reader.readByte();
      fields[fieldId] = reader.read();
    }

    List<Map<String, dynamic>>? answers;
    final answersField = fields[7];
    if (answersField != null && answersField is List) {
      answers = (answersField).cast<Map<String, dynamic>>();
    }

    return QuizScore(
      id: fields[0] as String,
      userId: fields[1] as String,
      userName: fields[2] as String,
      score: fields[3] as int,
      totalQuestions: fields[4] as int,
      category: fields[5] as String,
      timestamp: fields[6] as DateTime?,
      answers: answers,
    );
  }

  @override
  void write(BinaryWriter writer, QuizScore obj) {
    writer.writeByte(8);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.userId);
    writer.writeByte(2);
    writer.write(obj.userName);
    writer.writeByte(3);
    writer.write(obj.score);
    writer.writeByte(4);
    writer.write(obj.totalQuestions);
    writer.writeByte(5);
    writer.write(obj.category);
    writer.writeByte(6);
    writer.write(obj.timestamp);
    writer.writeByte(7);
    writer.write(obj.answers);
  }
}
