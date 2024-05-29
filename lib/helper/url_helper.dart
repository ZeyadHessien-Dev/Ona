import 'package:newcairo/helper/number_helper.dart';

class UrlChecker {
  static bool isWhatsApp(String url) {
    return url.contains('whatsapp://send') ||
        url.toLowerCase().contains('api.whatsapp.com/send') ||
        url.toLowerCase().startsWith('https://wa.me/') ||
        url.toLowerCase().startsWith('wa.me/');
  }

  static bool isOtherDirectAppLink(String url) {
    return UrlChecker.isGoogleMap(url) ||
        UrlChecker.isFacebook(url) ||
        UrlChecker.isMail(url) ||
        UrlChecker.isYoutube(url) ||
        UrlChecker.isInstagram(url);
    // UrlChecker.isTelephone(url) ||
    // UrlChecker.isTwitter(url) ||
    // UrlChecker.isTelegram(url) ||
    // UrlChecker.isSMS(url);
  }

  static bool isFacebook(String url) {
    return url.toLowerCase().contains('facebook.com/sharer/') || url.toLowerCase().contains('facebook.com');
  }

  static bool isGoogleMap(String url) {
    return url.toLowerCase().contains('maps.google.com/maps');
  }

  static bool isTelephone(String url) {
    return url.toLowerCase().startsWith('tel:');
  }

  static bool isTwitter(String url) {
    return url.toLowerCase().contains('twitter.com') || url.toLowerCase().startsWith('https://x.com');
  }

  static bool isMail(String url) {
    return url.toLowerCase().startsWith('mailto:');
  }

  static bool isSMS(String url) {
    return url.toLowerCase().startsWith('smsto:') || url.toLowerCase().startsWith('sms:');
  }

  static bool isYoutube(String url) {
    return url.toLowerCase().contains('youtube.com/');
  }

  static bool isInstagram(String url) {
    return url.toLowerCase().contains('instagram.com/');
  }

  static bool isTelegram(String url) {
    return url.toLowerCase().startsWith('https://t.me/') || url.toLowerCase().startsWith('t.me/');
  }
}

class UrlHandler {
  static String whatsApp(String url) {
    if (url.contains('wa.me')) {
      return url;
    }

    String phone = '';
    String text = '';

    final link = Uri.parse(url);
    final splitLink = link.query.split('&');

    splitLink.forEach((slink) {
      // whatsapp://send/?phone=01141189598
      if (slink.startsWith('phone=')) {
        print('phone: ${slink.replaceFirst('phone=', '')}');
        phone = Uri.decodeFull(slink.replaceFirst('phone=', ''));
        print('phone after decoding: $phone');
        phone = NumberHelper.handle(phone).trim();
      } else if (slink.startsWith('text=')) {
        text = slink.replaceFirst('text=', '');
      }
    });

    phone = phone.replaceAll('+', '').replaceAll(' ', '');

    print('-----------------------------------------');
    print('WhatsApp text: "$text"');
    print('WhatsApp phone: "$phone"');
    print('-----------------------------------------');

    return 'https://api.whatsapp.com/send?phone=$phone&text=$text';
  }

  static String telephone(String url) {
    return NumberHelper.handle(url);
  }

// static String facebook(String url) {
//   // https://www.facebook.com/sharer/sharer.php?u=https%3A%2F%2Fwww.3qarhome.com%2Fshare.php%3Fproduct_id%3D300
//   // https://www.facebook.com/dialog/share?app_id=87741124305&href=https%3A%2F%2Fyoutube.com%2Fwatch%3Fv%3DN6EjxSymCig%26feature%3Dshare&display=popup
//   return url;
// }
}
