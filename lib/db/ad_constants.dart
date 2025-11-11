// lib/constants/ad_constants.dart

// Production Ad Unit IDs ของคุณ
import 'package:flutter/foundation.dart' as foundation;

const String kProductionBannerAdUnitId = 'ca-app-pub-1977390833038446/7880070618';


// Test Ad Unit IDs ของ AdMob (สำหรับ Debug เท่านั้น)
const String kTestBannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';

// ...

// ฟังก์ชันช่วยเลือก Ad Unit ID ระหว่าง debug กับ production
// ควร import 'package:flutter/foundation.dart' as foundation;
String getBannerAdUnitId() {
  // kDebugMode เป็นค่าคงที่ที่มาจาก Flutter, เป็นจริงเมื่ออยู่ในโหมด debug
  // เป็นเท็จเมื่ออยู่ในโหมด release (เช่น flutter build apk --release)
  if (foundation.kDebugMode) {
    return kTestBannerAdUnitId;
  }
  return kProductionBannerAdUnitId;
}


