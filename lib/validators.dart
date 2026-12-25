import 'config.dart';

String? validateTitle(String? v) {
  final title = v?.trim() ?? '';

  if (title.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }

  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }

  return null;
}

String? validatePages(String? v) {
  final value = v?.trim() ?? '';

  if (value.isEmpty) {
    return 'กรุณากรอกจำนวนหน้า';
  }

  final pages = int.tryParse(value, radix: 10);

  if (pages == null) {
    return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  }

  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }

  return null;
}