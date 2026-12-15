# Privacy Policy for Electronics

**Effective date:** December 15, 2026

This policy explains what the **Electronics** app ("the app") does with information. The app is developed by Ahmed Khaled ("I", "me").

## Summary

- The app has no accounts, no ads and no advertising trackers.
- Your settings, favorites and saved boards stay on your device.
- Released versions send technical crash and performance reports, so I can find and fix problems.
- The MQTT Terminal sends your messages over the internet through a broker. With the default public broker, **other people can read them**.
- I don't sell your information.

## Information stored on your device

The app saves the following on your device so it works the way you left it:

- Theme and language
- Favorite articles
- Terminal settings and gamepad layout
- MQTT boards you save (including their MAC addresses) and your broker's address

I can't see this information. Depending on your device settings, it may be included in your own iCloud, Google or computer backups.

Values you type into the calculators are not sent anywhere.

## Crash and performance reports

Released versions of the app use [Sentry](https://sentry.io), an error reporting service. Reports may include:

- What went wrong and where in the app's code
- Device model, operating system version, app version and similar technical details, such as language and available memory
- Recent activity in the app before the problem, such as which screens were opened
- App session and performance information, such as whether a session crashed and how long screens took to load
- A random identifier for the app installation, which is not your name or an advertising ID

The app is set not to attach screenshots or personal details such as your name, email address or IP address to reports. As with any internet connection, Sentry's servers receive your IP address when a report is sent.

Reports are sent to Sentry's servers in the European Union (Germany). I use them only to keep the app working well. Sentry deletes them automatically after a limited period, normally within 90 days. See [Sentry's privacy policy](https://sentry.io/privacy/).

## Bluetooth

The BLE Terminal, Gamepad and Bluetooth Classic tools use Bluetooth to find and connect to devices you choose. Messages go directly between your device and the connected board. They are not sent to me, and the app does not save the conversation after you leave the screen.

## MQTT Terminal

The MQTT Terminal connects your device to your board over the internet through an MQTT broker. When you use it, the broker receives:

- Your messages and your board's replies
- Your board's MAC address, which is part of the message topic
- A connection identifier and your IP address

The default broker is `broker.hivemq.com`, a free public service run by HiveMQ. **Messages sent through it are public, and in the mobile and desktop apps the connection is not encrypted.** Don't send passwords, personal information or anything private. You can set a different broker in the app; its operator's privacy practices then apply.

I don't run the default broker or receive your messages. See [HiveMQ's website](https://www.hivemq.com) for its privacy information.

## Fonts

The app downloads some fonts from Google Fonts, usually the first time they are needed, and then keeps them on your device. Google receives your IP address and basic request information when this happens. See [Google's privacy policy](https://policies.google.com/privacy).

## Permissions

| Permission | Why the app uses it |
|---|---|
| Bluetooth | To find and connect to your boards and modules |
| Location (Android 11 and earlier only) | Those Android versions require it to scan for Bluetooth devices. The app does not determine, store or send your location |
| Internet | For the MQTT Terminal, font downloads and crash reports |

You can refuse or remove the Bluetooth and location permissions in your device settings. The calculators, Reference and Learn sections still work without them.

## Links and sharing

The app can open other apps and websites, such as an app store or your email app. Their own privacy policies apply. If you email me, I use your address and message only to reply and help you.

## Your choices and rights

- **Delete local information:** uninstall the app, or clear its data in your device settings where available. Copies in your own backups are managed by your backup service.
- **Stop crash reports:** the app has no switch for this at the moment. Uninstalling the app stops them.
- **Your legal rights:** depending on where you live, you may have the right to ask for access to your information, ask for its deletion, or object to its use. Contact me using the email below. Crash reports don't identify you by name, so I may not be able to tell which ones came from you.

## Children

The app is for a general audience and does not knowingly collect personal information that identifies children. If you believe a child has sent me personal information, contact me and I will delete it.

## Changes to this policy

I may update this policy when the app changes. The new version will be posted here with a new effective date.

## Contact

Ahmed Khaled: [ahmedkhaledibrahem@gmail.com](mailto:ahmedkhaledibrahem@gmail.com)
