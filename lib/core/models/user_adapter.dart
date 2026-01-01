import 'package:hive/hive.dart';
import 'user.dart';

class AppUserAdapter extends TypeAdapter<AppUser> {
  @override
  final int typeId = 0;

  @override
  AppUser read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numOfFields; i++) {
      final fieldId = reader.readByte();
      fields[fieldId] = reader.read();
    }
    return AppUser(
      uid: fields[0] as String,
      email: fields[1] as String,
      displayName: fields[2] as String?,
      createdAt: fields[3] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, AppUser obj) {
    writer.writeByte(4);
    writer.writeByte(0);
    writer.write(obj.uid);
    writer.writeByte(1);
    writer.write(obj.email);
    writer.writeByte(2);
    writer.write(obj.displayName);
    writer.writeByte(3);
    writer.write(obj.createdAt);
  }
}
