// Creates the right [MqttClient] for the platform: TCP on phones and
// desktop, secure WebSockets in the browser.
export 'mqtt_client_io.dart'
    if (dart.library.js_interop) 'mqtt_client_web.dart';
