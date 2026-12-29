import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:file_picker/file_picker.dart';

import '../../core/database/logbook_database.dart';

class LogbookBackupService {
  const LogbookBackupService._();

  static const formatV1 = 'logbook-aes-gcm-v1';
  static const formatV2 = 'logbook-aes-gcm-v2';
  static const _kdfPbkdf2Sha256 = 'pbkdf2-hmac-sha256';
  static const defaultPbkdf2Iterations = 210000;
  static const _saltByteLength = 16;

  static final _algorithm = AesGcm.with256bits();

  static Future<String?> exportBackup({
    required LogbookDatabase database,
    required String password,
  }) async {
    final snapshot = await database.exportSnapshot();
    final encoded = await encryptSnapshot(snapshot, password);
    final savedPath = await FilePicker.platform.saveFile(
      dialogTitle: 'Export Logbook backup',
      fileName: 'logbook-backup.logbook',
      bytes: encoded,
      type: FileType.custom,
      allowedExtensions: ['logbook'],
    );
    if (savedPath != null &&
        (Platform.isLinux || Platform.isMacOS || Platform.isWindows)) {
      await File(savedPath).writeAsBytes(encoded);
    }
    return savedPath;
  }

  static Future<bool> importBackup({
    required LogbookDatabase database,
    required String password,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Import Logbook backup',
      type: FileType.custom,
      allowedExtensions: ['logbook'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return false;
    final picked = result.files.single;
    var bytes = picked.bytes;
    if (bytes == null && picked.path != null) {
      bytes = await File(picked.path!).readAsBytes();
    }
    if (bytes == null) return false;
    final snapshot = await decryptSnapshot(bytes, password);
    await database.restoreSnapshot(snapshot);
    return true;
  }

  /// Encrypts [snapshot] into the v2 backup envelope using a random per-backup
  /// salt and PBKDF2-HMAC-SHA256 key derivation.
  static Future<Uint8List> encryptSnapshot(
    Map<String, dynamic> snapshot,
    String password, {
    int iterations = defaultPbkdf2Iterations,
  }) async {
    final salt = _randomBytes(_saltByteLength);
    final key = await _deriveKeyV2(
      password: password,
      salt: salt,
      iterations: iterations,
    );
    final payload = jsonEncode(snapshot);
    final box = await _algorithm.encrypt(utf8.encode(payload), secretKey: key);
    return Uint8List.fromList(
      utf8.encode(
        jsonEncode({
          'format': formatV2,
          'kdf': _kdfPbkdf2Sha256,
          'iterations': iterations,
          'salt': base64Encode(salt),
          'nonce': base64Encode(box.nonce),
          'cipherText': base64Encode(box.cipherText),
          'mac': base64Encode(box.mac.bytes),
        }),
      ),
    );
  }

  /// Decrypts either a v2 (PBKDF2 + random salt) or legacy v1 (HKDF) backup.
  static Future<Map<String, dynamic>> decryptSnapshot(
    Uint8List bytes,
    String password,
  ) async {
    final envelope = jsonDecode(utf8.decode(bytes)) as Map;
    final format = envelope['format'];
    final SecretKey key;
    if (format == formatV2) {
      if (envelope['kdf'] != _kdfPbkdf2Sha256) {
        throw const FormatException('Unsupported Logbook backup KDF.');
      }
      final iterations = envelope['iterations'];
      final saltRaw = envelope['salt'];
      if (iterations is! int || iterations <= 0 || saltRaw is! String) {
        throw const FormatException('Invalid Logbook backup KDF parameters.');
      }
      key = await _deriveKeyV2(
        password: password,
        salt: base64Decode(saltRaw),
        iterations: iterations,
      );
    } else if (format == formatV1) {
      key = await _deriveKeyV1(password);
    } else {
      throw const FormatException('Unsupported Logbook backup format.');
    }

    final box = SecretBox(
      base64Decode(envelope['cipherText'] as String),
      nonce: base64Decode(envelope['nonce'] as String),
      mac: Mac(base64Decode(envelope['mac'] as String)),
    );
    final clear = await _algorithm.decrypt(box, secretKey: key);
    final snapshot = jsonDecode(utf8.decode(clear)) as Map;
    return Map<String, dynamic>.from(snapshot);
  }

  static Uint8List _randomBytes(int length) {
    final rng = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => rng.nextInt(256)),
    );
  }

  static Future<SecretKey> _deriveKeyV2({
    required String password,
    required List<int> salt,
    required int iterations,
  }) =>
      Pbkdf2.hmacSha256(iterations: iterations, bits: 256).deriveKeyFromPassword(
        password: password,
        nonce: salt,
      );

  static Future<SecretKey> _deriveKeyV1(String password) =>
      Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
        secretKey: SecretKey(utf8.encode(password)),
        nonce: utf8.encode('logbook-backup-v1'),
        info: utf8.encode('local encrypted backup'),
      );
}
