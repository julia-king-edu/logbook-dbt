import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:file_picker/file_picker.dart';

import '../../core/database/logbook_database.dart';

class LogbookBackupService {
  const LogbookBackupService._();

  static final _algorithm = AesGcm.with256bits();

  static Future<String?> exportBackup({
    required LogbookDatabase database,
    required String password,
  }) async {
    final key = await _deriveKey(password);
    final payload = jsonEncode(await database.exportSnapshot());
    final box = await _algorithm.encrypt(utf8.encode(payload), secretKey: key);
    final encoded = utf8.encode(
      jsonEncode({
        'format': 'logbook-aes-gcm-v1',
        'nonce': base64Encode(box.nonce),
        'cipherText': base64Encode(box.cipherText),
        'mac': base64Encode(box.mac.bytes),
      }),
    );
    return FilePicker.platform.saveFile(
      dialogTitle: 'Export Logbook backup',
      fileName: 'logbook-backup.logbook',
      bytes: Uint8List.fromList(encoded),
      type: FileType.custom,
      allowedExtensions: ['logbook'],
    );
  }

  static Future<void> importBackup({
    required LogbookDatabase database,
    required String password,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Import Logbook backup',
      type: FileType.custom,
      allowedExtensions: ['logbook'],
      withData: true,
    );
    if (result == null || result.files.single.bytes == null) return;
    final envelope = jsonDecode(utf8.decode(result.files.single.bytes!)) as Map;
    if (envelope['format'] != 'logbook-aes-gcm-v1') {
      throw const FormatException('Unsupported Logbook backup format.');
    }
    final key = await _deriveKey(password);
    final box = SecretBox(
      base64Decode(envelope['cipherText'] as String),
      nonce: base64Decode(envelope['nonce'] as String),
      mac: Mac(base64Decode(envelope['mac'] as String)),
    );
    final clear = await _algorithm.decrypt(box, secretKey: key);
    final snapshot = jsonDecode(utf8.decode(clear)) as Map;
    await database.restoreSnapshot(Map<String, dynamic>.from(snapshot));
  }

  static Future<SecretKey> _deriveKey(String password) =>
      Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
        secretKey: SecretKey(utf8.encode(password)),
        nonce: utf8.encode('logbook-backup-v1'),
        info: utf8.encode('local encrypted backup'),
      );
}
