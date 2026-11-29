import 'package:flutter_test/flutter_test.dart';
import 'package:orsofey_downloader/core/models/app_settings.dart';
import 'package:orsofey_downloader/core/models/download_task.dart';
import 'package:orsofey_downloader/core/models/media_info.dart';

void main() {
  test('настройка выбора папки перед загрузкой сохраняется', () {
    const settings = AppSettings(askForDownloadDirectory: true);
    final restored = AppSettings.fromJson(settings.toJson());
    expect(restored.askForDownloadDirectory, isTrue);
    expect(restored.downloadDirectory, isEmpty);
  });

  test('папка конкретной загрузки сохраняется в задаче', () {
    final task = DownloadTask(
      id: '1',
      url: 'https://youtu.be/abc',
      title: 'Test',
      source: MediaSource.youtube,
      kind: DownloadKind.video,
      quality: 1080,
      container: 'mp4',
      audioBitrate: 192,
      createdAt: DateTime(2026),
      downloadDirectory: 'C:/Videos',
    );
    final restored = DownloadTask.fromJson(task.toJson());
    expect(restored.downloadDirectory, 'C:/Videos');
  });
}
