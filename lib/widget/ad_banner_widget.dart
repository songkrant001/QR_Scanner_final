import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdBannerWidget extends StatefulWidget {
  final String adUnitId; // รหัส Ad Unit ID ที่จะใช้
  final AdSize adSize;   // ขนาดของโฆษณา

  const AdBannerWidget({
    Key? key,
    required this.adUnitId,
    this.adSize = AdSize.banner, // กำหนดค่า default เป็น AdSize.banner
  }) : super(key: key);

  @override
  State<AdBannerWidget> createState() => _AdBannerWidgetState();
}

class _AdBannerWidgetState extends State<AdBannerWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: widget.adUnitId, // ใช้ Ad Unit ID ที่รับเข้ามา
      size: widget.adSize,     // ใช้ขนาดโฆษณาที่รับเข้ามา
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          debugPrint('✅ AdBannerWidget loaded: ${widget.adUnitId}');
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          debugPrint('❌ AdBannerWidget failed to load: ${widget.adUnitId} - ${error.code} - ${error.message}');
          ad.dispose(); // ปล่อยทรัพยากรของ Ad ที่โหลดไม่สำเร็จ
          setState(() {
            _isAdLoaded = false; // ตั้งสถานะว่าโหลดไม่สำเร็จ
          });
          // คุณอาจเพิ่ม logic ในการลองโหลดใหม่หลังจากหน่วงเวลาตรงนี้ได้
        },
        onAdOpened: (Ad ad) => debugPrint('AdBannerWidget opened: ${widget.adUnitId}'),
        onAdClosed: (Ad ad) => debugPrint('AdBannerWidget closed: ${widget.adUnitId}'),
        onAdImpression: (Ad ad) => debugPrint('AdBannerWidget impression: ${widget.adUnitId}'),
      ),
    );
    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose(); // สำคัญมาก: ปล่อยทรัพยากรเมื่อ Widget ถูกนำออก
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isAdLoaded && _bannerAd != null) {
      return Container(
        alignment: Alignment.center,
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      );
    } else {
      // สามารถเปลี่ยนเป็น Container() เปล่าๆ หรือ SizedBox() ก็ได้
      return SizedBox(
        width: widget.adSize.width.toDouble(),
        height: widget.adSize.height.toDouble(),
        
      );
    }
  }
}
