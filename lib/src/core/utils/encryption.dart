import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class SecureStorage {
  static const _storage = FlutterSecureStorage();
  static const _encryptionKey = 'your_32_byte_encryption_key_here'; // In prod, inject from env

  static Future<void> write(String key, String value) async {
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(
      encrypt.AES(encrypt.Key.fromUtf8(_encryptionKey)),
    );
    final encrypted = encrypter.encrypt(value, iv: iv);
    await _storage.write(key: key, value: encrypted.base64);
  }

  static Future<String?> read(String key) async {
    final encrypted = await _storage.read(key: key);
    if (encrypted == null) return null;
    
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(
      encrypt.AES(encrypt.Key.fromUtf8(_encryptionKey)),
    );
    return encrypter.decrypt(encrypt.Encrypted.fromBase64(encrypted), iv: iv);
  }

  static Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }
}