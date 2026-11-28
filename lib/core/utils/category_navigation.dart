import 'package:flutter/foundation.dart';

/// اسم القسم المطلوب فتحه في صفحة المنتجات.
/// بتبقى null لما مفيش طلب (أو الطلب اتنفذ).
final ValueNotifier<String?> openCategoryRequest = ValueNotifier<String?>(null);