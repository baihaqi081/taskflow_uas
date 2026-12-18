
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/main.dart';

void main() {
  test('TaskFlow membuat model tugas dengan benar', () {
    const task = Task(
      title: 'Belajar Flutter',
      description: 'Mengerjakan UTS',
      dueDate: '2026-10-21',
    );

    expect(task.title, 'Belajar Flutter');
    expect(task.description, 'Mengerjakan UTS');
    expect(task.isDone, false);
  });

  test('Task dapat dikonversi ke dan dari Map', () {
    const task = Task(
      id: 1,
      title: 'Tes SQLite',
      description: 'Tes penyimpanan',
      dueDate: '2026-10-21',
      isDone: true,
    );

    final restored = Task.fromMap(task.toMap());

    expect(restored.id, 1);
    expect(restored.title, 'Tes SQLite');
    expect(restored.isDone, true);
  });

  test('copyWith mengubah status tetapi mempertahankan lampiran', () {
    const task = Task(
      id: 5,
      title: 'Foto bukti',
      description: 'Uji lampiran',
      dueDate: '2026-12-18',
      photoPath: '/data/task_photos/task_1.jpg',
      latitude: -7.9525,
      longitude: 112.6089,
    );

    final done = task.copyWith(isDone: true);

    expect(done.isDone, true);
    expect(done.photoPath, task.photoPath);
    expect(done.latitude, task.latitude);
    expect(done.longitude, task.longitude);
  });

  test('Task menyimpan dan memulihkan foto serta koordinat via Map', () {
    const task = Task(
      id: 7,
      title: 'Lampiran',
      description: 'Foto dan lokasi',
      dueDate: '2026-12-18',
      photoPath: '/data/task_photos/task_2.jpg',
      latitude: -7.9525,
      longitude: 112.6089,
    );

    final restored = Task.fromMap(task.toMap());

    expect(restored.hasPhoto, true);
    expect(restored.hasLocation, true);
    expect(restored.photoPath, '/data/task_photos/task_2.jpg');
    expect(restored.latitude, -7.9525);
    expect(restored.longitude, 112.6089);
  });

  test('Tugas tanpa lampiran (data UTS) tetap valid', () {
    final restored = Task.fromMap({
      'id': 1,
      'title': 'Tugas lama',
      'description': 'Dibuat saat UTS',
      'dueDate': '2026-10-23',
      'isDone': 0,
      'photoPath': null,
      'latitude': null,
      'longitude': null,
    });

    expect(restored.hasPhoto, false);
    expect(restored.hasLocation, false);
  });

  test('Ekspor JSON tidak menyertakan data base64 foto', () {
    const task = Task(
      id: 2,
      title: 'Web',
      description: 'Foto base64',
      dueDate: '2026-12-18',
      photoPath: 'data:image/jpeg;base64,AAAA',
    );

    expect(task.toExportMap()['photoPath'], isNot(startsWith('data:')));
  });
}
