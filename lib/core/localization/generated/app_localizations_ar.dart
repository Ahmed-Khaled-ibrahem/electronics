// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إلكترونيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get welcomeTitle => 'أهلًا بك 👋';

  @override
  String get welcomeSubtitle => 'اجعلها إلكترونية';

  @override
  String get featuresTitle => 'المميزات';

  @override
  String get featuresEmptyTitle => 'الأدوات في الطريق';

  @override
  String get featuresEmptySubtitle =>
      'ستظهر هنا الحاسبات والمراجع والدروس قريبًا.';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get systemDefault => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get moreApps => 'تطبيقات أخرى للمطوّر';

  @override
  String get moreAppsSubtitle => 'اكتشف تطبيقات أخرى على المتجر';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String version(String version) {
    return 'الإصدار $version';
  }

  @override
  String get craftedBy => 'صُنع بعناية بواسطة';

  @override
  String get couldNotOpenLink => 'تعذّر فتح الرابط';

  @override
  String get emailCopied => 'تم نسخ البريد الإلكتروني';

  @override
  String get errorGeneric => 'حدث خطأ ما';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get goHome => 'العودة للرئيسية';

  @override
  String get calculators => 'الحاسبات';

  @override
  String get enterValues => 'أدخل القيم للحساب';

  @override
  String get invalidInput => 'قيمة غير صالحة';

  @override
  String get copied => 'تم النسخ';

  @override
  String get formula => 'المعادلة';

  @override
  String get calcOhmsLaw => 'قانون أوم';

  @override
  String get calcOhmsLawDesc =>
      'احسب الجهد والتيار والمقاومة والقدرة من أي قيمتين';

  @override
  String get calcResistorColor => 'ألوان المقاومة';

  @override
  String get calcResistorColorDesc => 'من حلقات الألوان إلى القيمة والعكس';

  @override
  String get calcSmd => 'مقاومة SMD';

  @override
  String get calcSmdDesc => 'فك أكواد 103 و4R7 وEIA-96';

  @override
  String get calcCapacitor => 'كود المكثف';

  @override
  String get calcCapacitorDesc => 'حوّل 104 إلى 100 نانوفاراد';

  @override
  String get calcDivider => 'مقسّم الجهد';

  @override
  String get calcDividerDesc => 'جهد الخرج لمقاومتين';

  @override
  String get calcLed => 'مقاومة الليد';

  @override
  String get calcLedDesc => 'المقاومة المناسبة لليد';

  @override
  String get calcSeriesParallel => 'توالي وتوازي';

  @override
  String get calcSeriesParallelDesc => 'اجمع المقاومات أو المكثفات';

  @override
  String get calcTimeConstant => 'ثابت الزمن RC / RL';

  @override
  String get calcTimeConstantDesc => 'ثابت الزمن وتردد القطع';

  @override
  String get calc555 => 'مؤقت 555';

  @override
  String get calc555Desc => 'توقيت غير مستقر وأحادي الاستقرار';

  @override
  String get calcOpAmp => 'كسب مكبر العمليات';

  @override
  String get calcOpAmpDesc => 'عاكس وغير عاكس';

  @override
  String get calcBattery => 'عمر البطارية';

  @override
  String get calcBatteryDesc => 'كم ستعمل البطارية؟';

  @override
  String get calcWire => 'مقاس السلك';

  @override
  String get calcWireDesc => 'مقاس AWG وهبوط الجهد';

  @override
  String get calcUnits => 'محوّل الوحدات';

  @override
  String get calcUnitsDesc => 'mA ↔ A و µF ↔ nF و dB';

  @override
  String get calcBase => 'أنظمة العد';

  @override
  String get calcBaseDesc => 'ثنائي، سداسي عشري، ثماني، عشري';

  @override
  String get voltage => 'الجهد';

  @override
  String get current => 'التيار';

  @override
  String get resistance => 'المقاومة';

  @override
  String get power => 'القدرة';

  @override
  String get capacitance => 'السعة';

  @override
  String get inductance => 'الحث';

  @override
  String get frequency => 'التردد';

  @override
  String get ohmsHint => 'اكتب أي قيمتين وسيتم حساب الباقي فورًا.';

  @override
  String get colorsToValue => 'الألوان ← القيمة';

  @override
  String get valueToColors => 'القيمة ← الألوان';

  @override
  String bandsCount(int count) {
    return '$count حلقات';
  }

  @override
  String get tolerance => 'السماحية';

  @override
  String get tempco => 'المعامل الحراري';

  @override
  String get tapBandHint => 'اختر حلقة ثم اختر لونها';

  @override
  String get outOfRange => 'لا يمكن تمثيلها بحلقات الألوان';

  @override
  String roundedTo(String value) {
    return 'تم التقريب إلى $value';
  }

  @override
  String get colorBlack => 'أسود';

  @override
  String get colorBrown => 'بني';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorOrange => 'برتقالي';

  @override
  String get colorYellow => 'أصفر';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get colorViolet => 'بنفسجي';

  @override
  String get colorGrey => 'رمادي';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorGold => 'ذهبي';

  @override
  String get colorSilver => 'فضي';

  @override
  String get marking => 'الكود المطبوع';

  @override
  String get codeType => 'نوع الكود';

  @override
  String get typicalTolerance => 'السماحية المعتادة';

  @override
  String get unknownCode => 'كود غير معروف';

  @override
  String get smdThreeDigit => '3 أرقام';

  @override
  String get smdFourDigit => '4 أرقام';

  @override
  String get smdEia96 => 'EIA-96';

  @override
  String get smdRNotation => 'R = فاصلة عشرية';

  @override
  String get smdJumper => 'وصلة صفر أوم';

  @override
  String get inputVoltage => 'جهد الدخل';

  @override
  String get outputVoltage => 'جهد الخرج';

  @override
  String get dividerRatio => 'النسبة';

  @override
  String powerIn(String name) {
    return 'القدرة في $name';
  }

  @override
  String get ledColor => 'لون الليد';

  @override
  String get supplyVoltage => 'جهد المصدر';

  @override
  String get forwardVoltage => 'جهد الليد الأمامي';

  @override
  String get ledCurrent => 'تيار الليد';

  @override
  String get ledCount => 'عدد الليدات على التوالي';

  @override
  String get nearestStandard => 'المقاومة القياسية (E12)';

  @override
  String get exactValue => 'القيمة الدقيقة';

  @override
  String get recommendedRating => 'القدرة المقترحة';

  @override
  String get ledVoltageTooLow =>
      'يجب أن يكون جهد المصدر أعلى من مجموع جهود الليدات';

  @override
  String get resistors => 'مقاومات';

  @override
  String get capacitors => 'مكثفات';

  @override
  String get addComponent => 'إضافة';

  @override
  String get series => 'توالي';

  @override
  String get parallel => 'توازي';

  @override
  String get timeConstant => 'ثابت الزمن (τ)';

  @override
  String get settlingTime => 'زمن الاستقرار (5τ)';

  @override
  String get cutoffFrequency => 'تردد القطع';

  @override
  String get astable => 'غير مستقر';

  @override
  String get monostable => 'أحادي الاستقرار';

  @override
  String get period => 'الدورة';

  @override
  String get highTime => 'زمن المستوى العالي';

  @override
  String get lowTime => 'زمن المستوى المنخفض';

  @override
  String get dutyCycle => 'دورة العمل';

  @override
  String get pulseWidth => 'عرض النبضة';

  @override
  String get trigger => 'القدح';

  @override
  String get output => 'الخرج';

  @override
  String get input => 'الدخل';

  @override
  String get inverting => 'عاكس';

  @override
  String get nonInverting => 'غير عاكس';

  @override
  String get gain => 'الكسب';

  @override
  String get gainDb => 'الكسب (dB)';

  @override
  String get batteryCapacity => 'سعة البطارية';

  @override
  String get loadCurrent => 'تيار الحمل';

  @override
  String get usableCapacity => 'السعة القابلة للاستخدام';

  @override
  String get batteryLife => 'عمر البطارية';

  @override
  String get totalHours => 'إجمالي الساعات';

  @override
  String get effectiveCapacity => 'السعة الفعلية';

  @override
  String get unitDay => 'ي';

  @override
  String get unitHour => 'س';

  @override
  String get unitMinute => 'د';

  @override
  String get copper => 'نحاس';

  @override
  String get aluminum => 'ألومنيوم';

  @override
  String get diameter => 'القطر';

  @override
  String get crossSection => 'مساحة المقطع';

  @override
  String get resistancePerKm => 'المقاومة لكل كم';

  @override
  String get voltageDrop => 'هبوط الجهد';

  @override
  String get wireLength => 'الطول (اتجاه واحد)';

  @override
  String dropOfSupply(String percent) {
    return '$percent% من جهد المصدر';
  }

  @override
  String get wireResistance => 'مقاومة السلك (ذهابًا وإيابًا)';

  @override
  String get powerLoss => 'فقد القدرة';

  @override
  String get decibels => 'الديسيبل';

  @override
  String get ratio => 'النسبة';

  @override
  String get decimal => 'عشري';

  @override
  String get hexadecimal => 'سداسي عشري';

  @override
  String get binary => 'ثنائي';

  @override
  String get octal => 'ثماني';

  @override
  String get signedValue => 'بإشارة (المتمم الثنائي)';

  @override
  String get tapBitsHint => 'اضغط على البت لقلبه';

  @override
  String tooLargeForBits(int bits) {
    return 'أكبر من $bits بت';
  }

  @override
  String get reference => 'المراجع';

  @override
  String get referenceSearchHint => 'ابحث عن أطراف، دوائر متكاملة، حساسات…';

  @override
  String get favorites => 'المفضلة';

  @override
  String get folders => 'المجلدات';

  @override
  String get learn => 'تعلّم';

  @override
  String get learnSearchHint => 'ابحث في الدروس…';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا عناصر',
    );
    return '$_temp0';
  }

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0';
  }

  @override
  String get noResultsHint => 'جرّب كلمة أخرى، مثل رقم القطعة أو وسم.';

  @override
  String get emptyFolder => 'هذا المجلد فارغ حاليًا.';

  @override
  String get addFavorite => 'إضافة إلى المفضلة';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get copyCode => 'نسخ الكود';

  @override
  String get codeCopied => 'تم نسخ الكود';

  @override
  String get calloutNote => 'ملاحظة';

  @override
  String get calloutTip => 'نصيحة';

  @override
  String get calloutWarning => 'تحذير';

  @override
  String get pinColumn => 'الطرف';

  @override
  String get functionColumn => 'الوظيفة';

  @override
  String get truthTable => 'جدول الحقيقة';

  @override
  String get invalidBlock => 'تعذّر عرض هذا الجزء من الصفحة';

  @override
  String get notFound => 'غير موجود';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get bleTerminal => 'BLE';

  @override
  String get classicTerminal => 'بلوتوث كلاسيك';

  @override
  String get terminalMessageHint => 'رسالة';

  @override
  String get terminalNotConnected => 'غير متصل';

  @override
  String get terminalSend => 'إرسال';

  @override
  String get terminalEmptyTitle => 'لا توجد رسائل بعد';

  @override
  String get terminalEmptyHint =>
      'اكتب أمرًا بالأسفل. كل ما يرسله الجهاز يظهر هنا.';

  @override
  String get terminalOptions => 'خيارات';

  @override
  String get statusConnecting => 'جارٍ الاتصال…';

  @override
  String get statusConnected => 'متصل';

  @override
  String get statusDisconnected => 'غير متصل';

  @override
  String get statusFailed => 'فشل الاتصال';

  @override
  String get lineEndingNone => 'بدون نهاية سطر';

  @override
  String get displayText => 'عرض كنص';

  @override
  String get displayHex => 'عرض بالست عشري';

  @override
  String get showTimestamps => 'التوقيت';

  @override
  String get clearLog => 'مسح الرسائل';

  @override
  String get setupGuide => 'دليل التجهيز';

  @override
  String get howToConnect => 'طريقة الاتصال';

  @override
  String get reconnect => 'إعادة الاتصال';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String sendFailed(String error) {
    return 'تعذّر الإرسال: $error';
  }

  @override
  String connectFailed(String error) {
    return 'تعذّر الاتصال: $error';
  }

  @override
  String connectedTo(String name) {
    return 'متصل بـ $name';
  }

  @override
  String disconnectedFrom(String name) {
    return 'انقطع الاتصال بـ $name';
  }

  @override
  String get connectionLost => 'انقطع الاتصال';

  @override
  String get scan => 'بحث';

  @override
  String get stopScan => 'إيقاف';

  @override
  String get scanning => 'جارٍ البحث…';

  @override
  String get nearbyDevices => 'الأجهزة القريبة';

  @override
  String get noDevicesFound => 'لم يُعثر على أجهزة';

  @override
  String get noDevicesHint =>
      'تأكد أن اللوحة تعمل وتبث إعلانها، ثم ابحث مجددًا.';

  @override
  String get unnamedDevice => 'جهاز بلا اسم';

  @override
  String get showUnnamed => 'إظهار الأجهزة بلا اسم';

  @override
  String get hideUnnamed => 'إخفاء الأجهزة بلا اسم';

  @override
  String get uartBadge => 'UART';

  @override
  String get bluetoothOff => 'البلوتوث مغلق';

  @override
  String get bluetoothOffHint =>
      'شغّل البلوتوث للعثور على الأجهزة والاتصال بها.';

  @override
  String get bluetoothOffHintIos =>
      'شغّل البلوتوث من مركز التحكم أو الإعدادات.';

  @override
  String get turnOn => 'تشغيل';

  @override
  String get bluetoothDenied => 'يلزم إذن البلوتوث';

  @override
  String get bluetoothDeniedHint =>
      'اسمح للتطبيق باستخدام البلوتوث (الأجهزة القريبة) للبحث والاتصال.';

  @override
  String get allowAccess => 'السماح';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get bluetoothUnsupported => 'البلوتوث غير متاح';

  @override
  String get bluetoothUnsupportedHint =>
      'لا يحتوي هذا الجهاز على محوّل بلوتوث تستطيع هذه الميزة استخدامه.';

  @override
  String get bleStep1 => 'ارفع كود BLE UART من دليل التجهيز إلى ESP32.';

  @override
  String get bleStep2 => 'اضغط بحث واختر لوحتك. أجهزة UART مميزة وتظهر أولًا.';

  @override
  String get bleStep3 => 'اكتب أمرًا وأرسله. تظهر الردود كمحادثة.';

  @override
  String get dataChannel => 'قناة البيانات';

  @override
  String get chooseChannel => 'اختيار قناة البيانات';

  @override
  String get chooseChannelHint =>
      'اختر الخاصية التي تستقبل منها (notify) والتي ترسل إليها (write).';

  @override
  String get receiveChannel => 'استقبال';

  @override
  String get sendChannel => 'إرسال';

  @override
  String get done => 'تم';

  @override
  String get noUartFound =>
      'لم يُعثر على خاصية تسلسلية. اختر واحدة من الخيارات ← قناة البيانات.';

  @override
  String channelInfo(String profile, int mtu) {
    return '$profile · MTU $mtu';
  }

  @override
  String get customChannel => 'قناة مخصّصة';

  @override
  String get pairedDevices => 'الأجهزة المقترنة';

  @override
  String get noPairedDevices => 'لا توجد أجهزة مقترنة';

  @override
  String get noPairedDevicesHint =>
      'اقترن بـ HC-05 / HC-06 أولًا من إعدادات البلوتوث في أندرويد (الرمز 1234 أو 0000).';

  @override
  String get pairNewDevice => 'إقران جهاز جديد';

  @override
  String get refresh => 'تحديث';

  @override
  String get classicStep1 =>
      'وصّل الوحدة وشغّلها. يومض الليد بسرعة أثناء الانتظار.';

  @override
  String get classicStep2 =>
      'اقترن بها من إعدادات البلوتوث في أندرويد بالرمز 1234 أو 0000.';

  @override
  String get classicStep3 => 'اخترها من القائمة بالأسفل وابدأ المحادثة.';

  @override
  String get androidOnly => 'متاح على أندرويد فقط';

  @override
  String get androidOnlyHint =>
      'لا يدعم الآيفون البلوتوث الكلاسيكي التسلسلي (SPP). استخدم BLE مع ESP32 أو وحدة HM-10 بدلًا منه.';

  @override
  String get mqttTerminal => 'MQTT';

  @override
  String get mqttPublicTitle => 'عامة وغير مؤمّنة';

  @override
  String get mqttPublicBody =>
      'تمر الرسائل عبر وسيط (Broker) عام على الإنترنت بلا كلمة مرور ولا تشفير. أي شخص يعرف عنوان MAC للوحتك يمكنه قراءتها وإرسال أوامر لها. لا ترسل كلمات مرور ولا تتحكم في أي شيء خطير.';

  @override
  String get yourBoards => 'لوحاتك';

  @override
  String get noBoards => 'لا توجد لوحات بعد';

  @override
  String get noBoardsHint =>
      'أضف ESP32 بعنوان MAC الخاص به. يطبعه الكود في الشاشة التسلسلية (Serial Monitor).';

  @override
  String get addBoard => 'إضافة لوحة';

  @override
  String get macAddress => 'عنوان MAC';

  @override
  String get invalidMac =>
      'أدخل 12 رقمًا سداسيًا عشريًا، مثل 24:6F:28:AB:CD:EF';

  @override
  String get boardName => 'الاسم (اختياري)';

  @override
  String get boardNameHint => 'مثلًا: ESP32 الجراج';

  @override
  String get saveAndConnect => 'حفظ واتصال';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get broker => 'الوسيط (Broker)';

  @override
  String get brokerHost => 'العنوان';

  @override
  String get brokerPort => 'منفذ TCP';

  @override
  String get brokerWsPort => 'منفذ WebSocket (للويب)';

  @override
  String get brokerHint =>
      'يجب أن يستخدم كود ESP32 نفس عنوان الوسيط ومنفذ TCP.';

  @override
  String get useDefaultBroker => 'استخدام الوسيط الافتراضي';

  @override
  String brokerValue(String host) {
    return 'الوسيط: $host';
  }

  @override
  String mqttConnectingTo(String host) {
    return 'جارٍ الاتصال بـ $host…';
  }

  @override
  String mqttListening(String mac) {
    return 'تم الاتصال. الاستماع إلى اللوحة $mac';
  }

  @override
  String get mqttDeviceOnline => 'اللوحة متصلة';

  @override
  String get mqttDeviceOffline =>
      'اللوحة غير متصلة. تحقق من الطاقة والواي فاي.';

  @override
  String get mqttStep1 =>
      'ارفع كود MQTT من دليل التجهيز إلى ESP32 بعد كتابة اسم شبكة الواي فاي وكلمة مرورها.';

  @override
  String get mqttStep2 =>
      'افتح الشاشة التسلسلية على 115200 baud وانسخ عنوان MAC الذي يطبعه.';

  @override
  String get mqttStep3 =>
      'اضغط إضافة لوحة، الصق عنوان MAC وتحدث مع لوحتك من أي مكان.';

  @override
  String get calcPower => 'قدرة المقاومة';

  @override
  String get calcPowerDesc => 'الحرارة في المقاومة والقدرة المناسبة للشراء';

  @override
  String get calcFilter => 'مرشح RC / RL';

  @override
  String get calcFilterDesc => 'تردد القطع والاستجابة للتمرير المنخفض والعالي';

  @override
  String get calcLc => 'رنين LC';

  @override
  String get calcLcDesc => 'تردد الرنين لملف ومكثف';

  @override
  String get calcZener => 'منظم زينر';

  @override
  String get calcZenerDesc => 'مقاومة التوالي وقدرة الزينر';

  @override
  String get calcPack => 'حزمة بطاريات';

  @override
  String get calcPackDesc => 'خلايا على التوالي والتوازي';

  @override
  String get calcWireSize => 'اختيار السلك';

  @override
  String get calcWireSizeDesc => 'أرفع سلك يحقق هبوط الجهد المسموح';

  @override
  String get calcDecibel => 'الديسيبل';

  @override
  String get calcDecibelDesc => 'dB ونسب القدرة والجهد و dBm';

  @override
  String get calcWavelength => 'الطول الموجي';

  @override
  String get calcWavelengthDesc => 'التردد ⇄ الطول الموجي وطول الهوائي';

  @override
  String get calcCurrentDivider => 'مقسّم التيار';

  @override
  String get calcCurrentDividerDesc => 'كيف يتوزع التيار بين الفروع';

  @override
  String get knownValue => 'القيمة المعروفة';

  @override
  String get powerDissipated => 'القدرة المبددة';

  @override
  String get safetyMarginNote => 'اخترنا قدرة تساوي ضعف القدرة المبددة للأمان';

  @override
  String get lowPass => 'تمرير منخفض';

  @override
  String get highPass => 'تمرير عالٍ';

  @override
  String get signalFrequency => 'تردد الإشارة';

  @override
  String get phaseShift => 'إزاحة الطور';

  @override
  String get outputLevel => 'مستوى الخرج';

  @override
  String get resonantFrequency => 'تردد الرنين';

  @override
  String get angularFrequency => 'التردد الزاوي (ω)';

  @override
  String get reactanceAtResonance => 'الممانعة عند الرنين';

  @override
  String get characteristicImpedance => 'الممانعة المميزة';

  @override
  String get zenerVoltage => 'جهد الزينر';

  @override
  String get zenerMinCurrent => 'أقل تيار للزينر';

  @override
  String get seriesResistor => 'مقاومة التوالي';

  @override
  String get zenerPowerNoLoad => 'قدرة الزينر (بدون حمل)';

  @override
  String get resistorPower => 'قدرة المقاومة';

  @override
  String get zenerInputTooLow => 'يجب أن يكون جهد الدخل أعلى من جهد الزينر';

  @override
  String get zenerStandardNote =>
      'قرّبناها لأسفل إلى قيمة E12 ليحصل الزينر دائمًا على تيار كافٍ';

  @override
  String get cellType => 'نوع الخلية';

  @override
  String get chemistryAlkaline => 'قلوية';

  @override
  String get cellCapacity => 'سعة الخلية';

  @override
  String get cellsInSeries => 'خلايا على التوالي (S)';

  @override
  String get stringsInParallel => 'صفوف على التوازي (P)';

  @override
  String get packVoltage => 'جهد الحزمة (الاسمي)';

  @override
  String get fullVoltage => 'مشحونة بالكامل';

  @override
  String get emptyVoltage => 'فارغة (القطع)';

  @override
  String get packCapacity => 'سعة الحزمة';

  @override
  String get packEnergy => 'الطاقة';

  @override
  String get cellCount => 'عدد الخلايا';

  @override
  String get maxDrop => 'الهبوط المسموح';

  @override
  String get minimumWire => 'أقل مقاس للسلك';

  @override
  String get noWireFits => 'حتى سلك 4/0 AWG رفيع جدًا لهذا الهبوط';

  @override
  String get powerRatio => 'نسبة القدرة';

  @override
  String get voltageRatio => 'نسبة الجهد';

  @override
  String get linkedFieldsHint => 'اكتب في أي خانة وستتغير البقية.';

  @override
  String get absolutePower => 'القدرة المطلقة (dBm)';

  @override
  String get rmsInto50 => 'جهد RMS على 50 Ω';

  @override
  String get peakToPeakInto50 => 'جهد قمة لقمة على 50 Ω';

  @override
  String get wavelength => 'الطول الموجي';

  @override
  String get velocityFactor => 'معامل السرعة';

  @override
  String get velocityFactorHint =>
      '1 في الهواء، حوالي 0.66 في الكابل المحوري، 0.95 لهوائيات الأسلاك';

  @override
  String get halfWave => 'نصف موجة (λ/2)';

  @override
  String get quarterWave => 'ربع موجة (λ/4)';

  @override
  String get totalCurrent => 'التيار الكلي';

  @override
  String currentIn(String name) {
    return 'التيار في $name';
  }

  @override
  String get equivalentResistance => 'المقاومة المكافئة';

  @override
  String get branchVoltage => 'الجهد على الفروع';

  @override
  String get decrease => 'إنقاص';

  @override
  String get increase => 'زيادة';

  @override
  String get rateApp => 'قيّم التطبيق';

  @override
  String get rateAppSubtitle => 'أعجبك؟ تقييمك يساعدنا كثيرًا';

  @override
  String get shareApp => 'شارك التطبيق';

  @override
  String get shareAppSubtitle => 'أرسله لصديق يحب الإلكترونيات';

  @override
  String get shareAppMessage =>
      'تطبيق Electronics: حاسبات وأطراف القطع ودروس للمبتدئين في الإلكترونيات. مجاني على أندرويد وآيفون:';

  @override
  String get linkCopied => 'تم نسخ الرابط';

  @override
  String get enjoyAppTitle => 'هل أعجبك التطبيق؟';

  @override
  String get enjoyAppBody =>
      'قيّمه على المتجر أو شاركه مع صديق يحب الإلكترونيات، فهذا يساعدنا كثيرًا.';

  @override
  String get enjoyAppBodyShareOnly =>
      'شاركه مع صديق يحب الإلكترونيات، فهذا يساعدنا كثيرًا.';

  @override
  String get rateButton => 'قيّم';

  @override
  String get shareWithFriends => 'شارك مع أصدقائك';

  @override
  String get photoComingSoon => 'الصورة قريبًا';

  @override
  String get gamepad => 'ذراع التحكم';

  @override
  String get gamepadStep1 =>
      'ارفع برنامج ذراع التحكم من دليل الإعداد إلى لوحة ESP32.';

  @override
  String get gamepadStep2 => 'اضغط بحث واختر لوحتك (ESP32-Gamepad).';

  @override
  String get gamepadStep3 =>
      'استخدم أزرار التحكم. كل ضغطة وكل حركة لعصا التحكم تُرسل كسطر نصي قصير يقرؤه برنامجك.';

  @override
  String get gamepadLayout => 'التخطيط';

  @override
  String get layoutJoystickButtons => 'عصا تحكم + أزرار';

  @override
  String get layoutDpadButtons => 'أسهم + أزرار';

  @override
  String get layoutTwoJoysticks => 'عصاتا تحكم';

  @override
  String get gamepadSent => 'المُرسل';

  @override
  String get gamepadReceived => 'الجهاز';

  @override
  String get gamepadSelect => 'اختيار';

  @override
  String get gamepadStart => 'بدء';

  @override
  String get gamepadOptions => 'خيارات ذراع التحكم';

  @override
  String joystickLabel(String side) {
    return 'عصا التحكم $side';
  }

  @override
  String get joystickLeft => 'اليسرى';

  @override
  String get joystickRight => 'اليمنى';

  @override
  String get dpadUp => 'أعلى';

  @override
  String get dpadDown => 'أسفل';

  @override
  String get dpadLeft => 'يسار';

  @override
  String get dpadRight => 'يمين';
}
