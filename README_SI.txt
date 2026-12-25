Seer Channel Redirect - Theos Source

මෙය compile කරපු .dylib එකක් නොව Theos source project එකකි.

වැඩ කරන ආකාරය:
- 3105 process එකට tweak එක load වූ පසු තත්පර 3කින් Telegram channel link එක open කරයි.
- එකම app process එක තුළ නැවත නැවත channel එක open නොකරයි.
- Telegram නැත්නම් iOS එකේ link handler එකක් තිබේ නම් එය භාවිතා වේ.

Build:
1. Theos install කර iOS SDK සහ compiler setup කරන්න.
2. මෙම folder එකේ terminal එකෙන් make package කරන්න.
3. නිපදවන package එකේ dylib එක ඔබගේ app packaging/signing workflow එකට ඇතුළත් කරන්න.

වැදගත්:
- ඔබ upload කළ IPA එකේ Bundle ID: com.apple.mobile.MobileHouseArrest
- Executable: 3105
- මෙම source එකේ filter එක executable name 3105 ලෙස සකසා ඇත.
- මෙය compile/sign කරපු IPA එකක් නොවේ. Theos සහ app එකට ගැළපෙන injection/signing ක්‍රියාවලිය අවශ්‍යයි.
- IPA එක නැවත sign කිරීමෙන් පසු iOS trust/signing සීමා අනුව install වීම වෙනස් විය හැක.
