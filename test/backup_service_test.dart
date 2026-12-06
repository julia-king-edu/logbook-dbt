import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/features/backup/logbook_backup_service.dart';

void main() {
  group('LogbookBackupService', () {
    test('v2 round-trips snapshot with PBKDF2 and unique random salts', () async {
      final snapshot = {
        'schemaVersion': 18,
        'settings': {'dayStartHour': 4},
        'dailyLogs': [
          {'dateKey': '2026-12-06', 'dailyGoal': 'Stay grounded'},
        ],
      };

      final bytesA = await LogbookBackupService.encryptSnapshot(
        snapshot,
        'correct-horse-battery',
        iterations: 1000,
      );
      final bytesB = await LogbookBackupService.encryptSnapshot(
        snapshot,
        'correct-horse-battery',
        iterations: 1000,
      );

      final envA = jsonDecode(utf8.decode(bytesA)) as Map<String, dynamic>;
      final envB = jsonDecode(utf8.decode(bytesB)) as Map<String, dynamic>;

      expect(envA['format'], LogbookBackupService.formatV2);
      expect(envA['kdf'], 'pbkdf2-hmac-sha256');
      expect(envA['iterations'], 1000);
      expect(envA['salt'], isNot(envB['salt']));

      final restored = await LogbookBackupService.decryptSnapshot(
        bytesA,
        'correct-horse-battery',
      );
      expect(restored, snapshot);
    });

    test('v2 rejects wrong password', () async {
      final bytes = await LogbookBackupService.encryptSnapshot(
        {'schemaVersion': 18},
        'right-password',
        iterations: 1000,
      );

      await expectLater(
        LogbookBackupService.decryptSnapshot(bytes, 'wrong-password'),
        throwsA(isA<SecretBoxAuthenticationError>()),
      );
    });

    test('decrypts legacy v1 HKDF backups for backward compatibility', () async {
      const password = 'legacy-password';
      final snapshot = {'schemaVersion': 17, 'legacy': true};
      final key = await Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
        secretKey: SecretKey(utf8.encode(password)),
        nonce: utf8.encode('logbook-backup-v1'),
        info: utf8.encode('local encrypted backup'),
      );
      final box = await AesGcm.with256bits().encrypt(
        utf8.encode(jsonEncode(snapshot)),
        secretKey: key,
      );
      final legacyBytes = Uint8List.fromList(
        utf8.encode(
          jsonEncode({
            'format': LogbookBackupService.formatV1,
            'nonce': base64Encode(box.nonce),
            'cipherText': base64Encode(box.cipherText),
            'mac': base64Encode(box.mac.bytes),
          }),
        ),
      );

      final restored = await LogbookBackupService.decryptSnapshot(
        legacyBytes,
        password,
      );
      expect(restored, snapshot);
    });
  });
}
