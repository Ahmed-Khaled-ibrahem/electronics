// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Electronics';

  @override
  String get settings => 'Settings';

  @override
  String get welcomeTitle => 'Welcome, maker 👋';

  @override
  String get welcomeSubtitle => 'Make it electronic';

  @override
  String get featuresTitle => 'Features';

  @override
  String get featuresEmptyTitle => 'Tools are on the way';

  @override
  String get featuresEmptySubtitle =>
      'Calculators, references and lessons will appear here soon.';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAbout => 'About';

  @override
  String get systemDefault => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get moreApps => 'More apps by the developer';

  @override
  String get moreAppsSubtitle => 'Explore other apps on the store';

  @override
  String get contactUs => 'Contact us';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get craftedBy => 'Crafted with care by';

  @override
  String get couldNotOpenLink => 'Couldn\'t open the link';

  @override
  String get emailCopied => 'Email copied to clipboard';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get goHome => 'Go home';

  @override
  String get calculators => 'Calculators';

  @override
  String get enterValues => 'Enter values to calculate';

  @override
  String get invalidInput => 'Invalid value';

  @override
  String get copied => 'Copied';

  @override
  String get formula => 'Formula';

  @override
  String get calcOhmsLaw => 'Ohm\'s Law';

  @override
  String get calcOhmsLawDesc => 'Find V, I, R and P from any two';

  @override
  String get calcResistorColor => 'Resistor Colors';

  @override
  String get calcResistorColorDesc => 'Color bands to value and back';

  @override
  String get calcSmd => 'SMD Resistor';

  @override
  String get calcSmdDesc => 'Decode 103, 4R7 and EIA-96';

  @override
  String get calcCapacitor => 'Capacitor Code';

  @override
  String get calcCapacitorDesc => 'Turn 104 into 100 nF';

  @override
  String get calcDivider => 'Voltage Divider';

  @override
  String get calcDividerDesc => 'Output voltage of two resistors';

  @override
  String get calcLed => 'LED Resistor';

  @override
  String get calcLedDesc => 'Series resistor for your LEDs';

  @override
  String get calcSeriesParallel => 'Series & Parallel';

  @override
  String get calcSeriesParallelDesc => 'Combine resistors or capacitors';

  @override
  String get calcTimeConstant => 'RC / RL';

  @override
  String get calcTimeConstantDesc => 'Time constant and cutoff frequency';

  @override
  String get calc555 => '555 Timer';

  @override
  String get calc555Desc => 'Astable and monostable timing';

  @override
  String get calcOpAmp => 'Op-Amp Gain';

  @override
  String get calcOpAmpDesc => 'Inverting and non-inverting';

  @override
  String get calcBattery => 'Battery Life';

  @override
  String get calcBatteryDesc => 'How long will it run?';

  @override
  String get calcWire => 'Wire Gauge';

  @override
  String get calcWireDesc => 'AWG size and voltage drop';

  @override
  String get calcUnits => 'Unit Converter';

  @override
  String get calcUnitsDesc => 'mA ↔ A, µF ↔ nF, dB';

  @override
  String get calcBase => 'Number Base';

  @override
  String get calcBaseDesc => 'Binary, hex, octal, decimal';

  @override
  String get voltage => 'Voltage';

  @override
  String get current => 'Current';

  @override
  String get resistance => 'Resistance';

  @override
  String get power => 'Power';

  @override
  String get capacitance => 'Capacitance';

  @override
  String get inductance => 'Inductance';

  @override
  String get frequency => 'Frequency';

  @override
  String get ohmsHint =>
      'Type any two values — the other two are calculated instantly.';

  @override
  String get colorsToValue => 'Colors → Value';

  @override
  String get valueToColors => 'Value → Colors';

  @override
  String bandsCount(int count) {
    return '$count bands';
  }

  @override
  String get tolerance => 'Tolerance';

  @override
  String get tempco => 'Temperature coefficient';

  @override
  String get tapBandHint => 'Tap a band, then pick its color';

  @override
  String get outOfRange => 'Can\'t be encoded with color bands';

  @override
  String roundedTo(String value) {
    return 'Rounded to $value';
  }

  @override
  String get colorBlack => 'Black';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorRed => 'Red';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorViolet => 'Violet';

  @override
  String get colorGrey => 'Grey';

  @override
  String get colorWhite => 'White';

  @override
  String get colorGold => 'Gold';

  @override
  String get colorSilver => 'Silver';

  @override
  String get marking => 'Marking';

  @override
  String get codeType => 'Code type';

  @override
  String get typicalTolerance => 'Typical tolerance';

  @override
  String get unknownCode => 'Unrecognized code';

  @override
  String get smdThreeDigit => '3-digit';

  @override
  String get smdFourDigit => '4-digit';

  @override
  String get smdEia96 => 'EIA-96';

  @override
  String get smdRNotation => 'R = decimal point';

  @override
  String get smdJumper => 'Zero-ohm jumper';

  @override
  String get inputVoltage => 'Input voltage';

  @override
  String get outputVoltage => 'Output voltage';

  @override
  String get dividerRatio => 'Ratio';

  @override
  String powerIn(String name) {
    return 'Power in $name';
  }

  @override
  String get ledColor => 'LED color';

  @override
  String get supplyVoltage => 'Supply voltage';

  @override
  String get forwardVoltage => 'LED forward voltage';

  @override
  String get ledCurrent => 'LED current';

  @override
  String get ledCount => 'LEDs in series';

  @override
  String get nearestStandard => 'Standard resistor (E12)';

  @override
  String get exactValue => 'Exact';

  @override
  String get recommendedRating => 'Recommended rating';

  @override
  String get ledVoltageTooLow =>
      'Supply voltage must be higher than the LEDs\' total forward voltage';

  @override
  String get resistors => 'Resistors';

  @override
  String get capacitors => 'Capacitors';

  @override
  String get addComponent => 'Add';

  @override
  String get series => 'Series';

  @override
  String get parallel => 'Parallel';

  @override
  String get timeConstant => 'Time constant (τ)';

  @override
  String get settlingTime => 'Settling time (5τ)';

  @override
  String get cutoffFrequency => 'Cutoff frequency';

  @override
  String get astable => 'Astable';

  @override
  String get monostable => 'Monostable';

  @override
  String get period => 'Period';

  @override
  String get highTime => 'High time';

  @override
  String get lowTime => 'Low time';

  @override
  String get dutyCycle => 'Duty cycle';

  @override
  String get pulseWidth => 'Pulse width';

  @override
  String get trigger => 'Trigger';

  @override
  String get output => 'Output';

  @override
  String get input => 'Input';

  @override
  String get inverting => 'Inverting';

  @override
  String get nonInverting => 'Non-inverting';

  @override
  String get gain => 'Gain';

  @override
  String get gainDb => 'Gain (dB)';

  @override
  String get batteryCapacity => 'Battery capacity';

  @override
  String get loadCurrent => 'Load current';

  @override
  String get usableCapacity => 'Usable capacity';

  @override
  String get batteryLife => 'Battery life';

  @override
  String get totalHours => 'Total hours';

  @override
  String get effectiveCapacity => 'Effective capacity';

  @override
  String get unitDay => 'd';

  @override
  String get unitHour => 'h';

  @override
  String get unitMinute => 'm';

  @override
  String get copper => 'Copper';

  @override
  String get aluminum => 'Aluminum';

  @override
  String get diameter => 'Diameter';

  @override
  String get crossSection => 'Cross-section';

  @override
  String get resistancePerKm => 'Resistance per km';

  @override
  String get voltageDrop => 'Voltage drop';

  @override
  String get wireLength => 'Length (one way)';

  @override
  String dropOfSupply(String percent) {
    return '$percent% of supply voltage';
  }

  @override
  String get wireResistance => 'Wire resistance (round trip)';

  @override
  String get powerLoss => 'Power loss';

  @override
  String get decibels => 'Decibels';

  @override
  String get ratio => 'Ratio';

  @override
  String get decimal => 'Decimal';

  @override
  String get hexadecimal => 'Hexadecimal';

  @override
  String get binary => 'Binary';

  @override
  String get octal => 'Octal';

  @override
  String get signedValue => 'Signed (two\'s complement)';

  @override
  String get tapBitsHint => 'Tap bits to flip them';

  @override
  String tooLargeForBits(int bits) {
    return 'Too large for $bits bits';
  }

  @override
  String get reference => 'Reference';

  @override
  String get referenceSearchHint => 'Search pinouts, ICs, sensors…';

  @override
  String get favorites => 'Favorites';

  @override
  String get folders => 'Folders';

  @override
  String get learn => 'Learn';

  @override
  String get learnSearchHint => 'Search lessons…';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noResultsHint => 'Try another word, like a part number or a tag.';

  @override
  String get emptyFolder => 'This folder is empty for now.';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get copyCode => 'Copy code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get calloutNote => 'Note';

  @override
  String get calloutTip => 'Tip';

  @override
  String get calloutWarning => 'Warning';

  @override
  String get pinColumn => 'Pin';

  @override
  String get functionColumn => 'Function';

  @override
  String get truthTable => 'Truth table';

  @override
  String get invalidBlock => 'This part of the page could not be shown';

  @override
  String get notFound => 'Not found';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get bleTerminal => 'BLE';

  @override
  String get classicTerminal => 'Bluetooth Classic';

  @override
  String get terminalMessageHint => 'Message';

  @override
  String get terminalNotConnected => 'Not connected';

  @override
  String get terminalSend => 'Send';

  @override
  String get terminalEmptyTitle => 'No messages yet';

  @override
  String get terminalEmptyHint =>
      'Type a command below. Whatever the device sends shows up here.';

  @override
  String get terminalOptions => 'Options';

  @override
  String get statusConnecting => 'Connecting…';

  @override
  String get statusConnected => 'Connected';

  @override
  String get statusDisconnected => 'Disconnected';

  @override
  String get statusFailed => 'Connection failed';

  @override
  String get lineEndingNone => 'No line ending';

  @override
  String get displayText => 'Show as text';

  @override
  String get displayHex => 'Show as hex';

  @override
  String get showTimestamps => 'Timestamps';

  @override
  String get clearLog => 'Clear messages';

  @override
  String get setupGuide => 'Setup guide';

  @override
  String get howToConnect => 'How to connect';

  @override
  String get reconnect => 'Reconnect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String sendFailed(String error) {
    return 'Couldn\'t send: $error';
  }

  @override
  String connectFailed(String error) {
    return 'Couldn\'t connect: $error';
  }

  @override
  String connectedTo(String name) {
    return 'Connected to $name';
  }

  @override
  String disconnectedFrom(String name) {
    return 'Disconnected from $name';
  }

  @override
  String get connectionLost => 'Connection lost';

  @override
  String get scan => 'Scan';

  @override
  String get stopScan => 'Stop';

  @override
  String get scanning => 'Scanning…';

  @override
  String get nearbyDevices => 'Nearby devices';

  @override
  String get noDevicesFound => 'No devices found';

  @override
  String get noDevicesHint =>
      'Make sure your board is powered and advertising, then scan again.';

  @override
  String get unnamedDevice => 'Unnamed device';

  @override
  String get showUnnamed => 'Show unnamed devices';

  @override
  String get hideUnnamed => 'Hide unnamed devices';

  @override
  String get uartBadge => 'UART';

  @override
  String get bluetoothOff => 'Bluetooth is off';

  @override
  String get bluetoothOffHint =>
      'Turn on Bluetooth to find and connect to devices.';

  @override
  String get bluetoothOffHintIos =>
      'Turn on Bluetooth in Control Center or Settings.';

  @override
  String get turnOn => 'Turn on';

  @override
  String get bluetoothDenied => 'Bluetooth access needed';

  @override
  String get bluetoothDeniedHint =>
      'Allow this app to use Bluetooth (Nearby devices) to scan and connect.';

  @override
  String get allowAccess => 'Allow access';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get bluetoothUnsupported => 'Bluetooth isn\'t available';

  @override
  String get bluetoothUnsupportedHint =>
      'This device has no Bluetooth adapter this feature can use.';

  @override
  String get bleStep1 =>
      'Upload the BLE UART sketch from the setup guide to your ESP32.';

  @override
  String get bleStep2 =>
      'Tap Scan and pick your board. UART devices are marked and listed first.';

  @override
  String get bleStep3 =>
      'Type a command and send it. Replies show up like a chat.';

  @override
  String get dataChannel => 'Data channel';

  @override
  String get chooseChannel => 'Choose data channel';

  @override
  String get chooseChannelHint =>
      'Pick the characteristic to receive from (notify) and the one to send to (write).';

  @override
  String get receiveChannel => 'Receive';

  @override
  String get sendChannel => 'Send';

  @override
  String get done => 'Done';

  @override
  String get noUartFound =>
      'No serial characteristic found. Choose one from Options → Data channel.';

  @override
  String channelInfo(String profile, int mtu) {
    return '$profile · MTU $mtu';
  }

  @override
  String get customChannel => 'Custom channel';

  @override
  String get pairedDevices => 'Paired devices';

  @override
  String get noPairedDevices => 'No paired devices';

  @override
  String get noPairedDevicesHint =>
      'Pair your HC-05 / HC-06 in Android\'s Bluetooth settings first (PIN 1234 or 0000).';

  @override
  String get pairNewDevice => 'Pair new device';

  @override
  String get refresh => 'Refresh';

  @override
  String get classicStep1 =>
      'Wire the module and power it. Its LED blinks fast while waiting.';

  @override
  String get classicStep2 =>
      'Pair it in Android\'s Bluetooth settings with PIN 1234 or 0000.';

  @override
  String get classicStep3 => 'Pick it from the list below and start chatting.';

  @override
  String get androidOnly => 'Available on Android only';

  @override
  String get androidOnlyHint =>
      'iPhone doesn\'t support Bluetooth Classic serial (SPP). Use BLE with an ESP32 or an HM-10 module instead.';

  @override
  String get mqttTerminal => 'MQTT';

  @override
  String get mqttPublicTitle => 'Public and not secured';

  @override
  String get mqttPublicBody =>
      'Messages go through a public internet broker with no password or encryption. Anyone who knows your board\'s MAC address can read them and send it commands. Don\'t send passwords or control anything dangerous.';

  @override
  String get yourBoards => 'Your boards';

  @override
  String get noBoards => 'No boards yet';

  @override
  String get noBoardsHint =>
      'Add your ESP32 by its MAC address. The sketch prints it in the Serial Monitor.';

  @override
  String get addBoard => 'Add board';

  @override
  String get macAddress => 'MAC address';

  @override
  String get invalidMac => 'Enter 12 hex digits, like 24:6F:28:AB:CD:EF';

  @override
  String get boardName => 'Name (optional)';

  @override
  String get boardNameHint => 'e.g. Garage ESP32';

  @override
  String get saveAndConnect => 'Save and connect';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get broker => 'Broker';

  @override
  String get brokerHost => 'Host';

  @override
  String get brokerPort => 'TCP port';

  @override
  String get brokerWsPort => 'WebSocket port (web)';

  @override
  String get brokerHint =>
      'Your ESP32 sketch must use the same broker host and TCP port.';

  @override
  String get useDefaultBroker => 'Use the default broker';

  @override
  String brokerValue(String host) {
    return 'Broker: $host';
  }

  @override
  String mqttConnectingTo(String host) {
    return 'Connecting to $host…';
  }

  @override
  String mqttListening(String mac) {
    return 'Connected. Listening to board $mac';
  }

  @override
  String get mqttDeviceOnline => 'Board is online';

  @override
  String get mqttDeviceOffline =>
      'Board is offline. Check its power and Wi-Fi.';

  @override
  String get mqttStep1 =>
      'Upload the MQTT sketch from the setup guide to your ESP32, with your Wi-Fi name and password.';

  @override
  String get mqttStep2 =>
      'Open the Serial Monitor at 115200 baud and copy the MAC address it prints.';

  @override
  String get mqttStep3 =>
      'Tap Add board, paste the MAC and chat with your board from anywhere.';

  @override
  String get calcPower => 'Resistor Power';

  @override
  String get calcPowerDesc => 'Heat in a resistor and the rating to buy';

  @override
  String get calcFilter => 'RC / RL Filter';

  @override
  String get calcFilterDesc => 'Low-pass and high-pass cutoff and response';

  @override
  String get calcLc => 'LC Resonance';

  @override
  String get calcLcDesc => 'Resonant frequency of a coil and a capacitor';

  @override
  String get calcZener => 'Zener Regulator';

  @override
  String get calcZenerDesc => 'Series resistor and Zener power';

  @override
  String get calcPack => 'Battery Pack';

  @override
  String get calcPackDesc => 'Cells in series and parallel';

  @override
  String get calcWireSize => 'Wire Size';

  @override
  String get calcWireSizeDesc => 'Thinnest wire for an allowed voltage drop';

  @override
  String get calcDecibel => 'Decibels';

  @override
  String get calcDecibelDesc => 'dB, power and voltage ratios, dBm';

  @override
  String get calcWavelength => 'Wavelength';

  @override
  String get calcWavelengthDesc => 'Frequency ⇄ wavelength and antenna length';

  @override
  String get calcCurrentDivider => 'Current Divider';

  @override
  String get calcCurrentDividerDesc => 'How current splits between branches';

  @override
  String get knownValue => 'Known value';

  @override
  String get powerDissipated => 'Power dissipated';

  @override
  String get safetyMarginNote => 'Rating chosen at twice the dissipated power';

  @override
  String get lowPass => 'Low-pass';

  @override
  String get highPass => 'High-pass';

  @override
  String get signalFrequency => 'Signal frequency';

  @override
  String get phaseShift => 'Phase shift';

  @override
  String get outputLevel => 'Output level';

  @override
  String get resonantFrequency => 'Resonant frequency';

  @override
  String get angularFrequency => 'Angular frequency (ω)';

  @override
  String get reactanceAtResonance => 'Reactance at resonance';

  @override
  String get characteristicImpedance => 'Characteristic impedance';

  @override
  String get zenerVoltage => 'Zener voltage';

  @override
  String get zenerMinCurrent => 'Minimum Zener current';

  @override
  String get seriesResistor => 'Series resistor';

  @override
  String get zenerPowerNoLoad => 'Zener power (no load)';

  @override
  String get resistorPower => 'Resistor power';

  @override
  String get zenerInputTooLow =>
      'Input voltage must be higher than the Zener voltage';

  @override
  String get zenerStandardNote =>
      'Rounded down to E12 so the Zener always gets enough current';

  @override
  String get cellType => 'Cell type';

  @override
  String get chemistryAlkaline => 'Alkaline';

  @override
  String get cellCapacity => 'Cell capacity';

  @override
  String get cellsInSeries => 'Cells in series (S)';

  @override
  String get stringsInParallel => 'Strings in parallel (P)';

  @override
  String get packVoltage => 'Pack voltage (nominal)';

  @override
  String get fullVoltage => 'Fully charged';

  @override
  String get emptyVoltage => 'Empty (cutoff)';

  @override
  String get packCapacity => 'Pack capacity';

  @override
  String get packEnergy => 'Energy';

  @override
  String get cellCount => 'Cells';

  @override
  String get maxDrop => 'Allowed drop';

  @override
  String get minimumWire => 'Minimum wire size';

  @override
  String get noWireFits => 'Even 4/0 AWG is too thin for this drop';

  @override
  String get powerRatio => 'Power ratio';

  @override
  String get voltageRatio => 'Voltage ratio';

  @override
  String get linkedFieldsHint => 'Type in any field; the others follow.';

  @override
  String get absolutePower => 'Absolute power (dBm)';

  @override
  String get rmsInto50 => 'RMS voltage into 50 Ω';

  @override
  String get peakToPeakInto50 => 'Peak-to-peak into 50 Ω';

  @override
  String get wavelength => 'Wavelength';

  @override
  String get velocityFactor => 'Velocity factor';

  @override
  String get velocityFactorHint =>
      '1 in air, about 0.66 in coax, 0.95 for wire antennas';

  @override
  String get halfWave => 'Half wave (λ/2)';

  @override
  String get quarterWave => 'Quarter wave (λ/4)';

  @override
  String get totalCurrent => 'Total current';

  @override
  String currentIn(String name) {
    return 'Current in $name';
  }

  @override
  String get equivalentResistance => 'Equivalent resistance';

  @override
  String get branchVoltage => 'Voltage across branches';

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Increase';

  @override
  String get rateApp => 'Rate the app';

  @override
  String get rateAppSubtitle => 'Enjoying it? A review helps a lot';

  @override
  String get shareApp => 'Share the app';

  @override
  String get shareAppSubtitle => 'Send it to a friend who builds electronics';

  @override
  String get shareAppMessage =>
      'Electronics: calculators, pinouts and beginner lessons for makers. Free on Android and iPhone:';

  @override
  String get linkCopied => 'Link copied to clipboard';

  @override
  String get enjoyAppTitle => 'Enjoying the app?';

  @override
  String get enjoyAppBody =>
      'Rate it on the store or share it with a friend who builds electronics. It really helps.';

  @override
  String get enjoyAppBodyShareOnly =>
      'Share it with a friend who builds electronics. It really helps.';

  @override
  String get rateButton => 'Rate';

  @override
  String get shareWithFriends => 'Share with friends';

  @override
  String get photoComingSoon => 'Photo coming soon';

  @override
  String get gamepad => 'Gamepad';

  @override
  String get gamepadStep1 =>
      'Upload the gamepad sketch from the setup guide to your ESP32.';

  @override
  String get gamepadStep2 => 'Tap Scan and pick your board (ESP32-Gamepad).';

  @override
  String get gamepadStep3 =>
      'Use the controls. Every press and stick move is sent as a short text line your code reads.';

  @override
  String get gamepadLayout => 'Layout';

  @override
  String get layoutJoystickButtons => 'Joystick + buttons';

  @override
  String get layoutDpadButtons => 'D-pad + buttons';

  @override
  String get layoutTwoJoysticks => 'Two joysticks';

  @override
  String get gamepadSent => 'Sent';

  @override
  String get gamepadReceived => 'Device';

  @override
  String get gamepadSelect => 'Select';

  @override
  String get gamepadStart => 'Start';

  @override
  String get gamepadOptions => 'Gamepad options';

  @override
  String joystickLabel(String side) {
    return '$side joystick';
  }

  @override
  String get joystickLeft => 'Left';

  @override
  String get joystickRight => 'Right';

  @override
  String get dpadUp => 'Up';

  @override
  String get dpadDown => 'Down';

  @override
  String get dpadLeft => 'Left';

  @override
  String get dpadRight => 'Right';
}
