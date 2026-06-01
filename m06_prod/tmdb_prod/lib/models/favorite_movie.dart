// Hive-backed favourite. We write the TypeAdapter by hand instead of
// generating one — gives the student a clear picture of what
// `dart run build_runner build` would have produced.

import 'package:hive_ce/hive.dart';

class FavoriteMovie {
  FavoriteMovie({
    required this.id,
    required this.title,
    required this.posterPath,
  });

  final int id;
  final String title;
  final String? posterPath;
}

class FavoriteMovieAdapter extends TypeAdapter<FavoriteMovie> {
  @override
  final int typeId = 1;

  @override
  FavoriteMovie read(BinaryReader reader) {
    return FavoriteMovie(
      id: reader.readInt(),
      title: reader.readString(),
      posterPath: reader.readBool() ? reader.readString() : null,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteMovie obj) {
    writer
      ..writeInt(obj.id)
      ..writeString(obj.title)
      ..writeBool(obj.posterPath != null);
    if (obj.posterPath != null) {
      writer.writeString(obj.posterPath!);
    }
  }
}
