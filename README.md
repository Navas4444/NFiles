# NFiles 10.0

A One UI-inspired file manager for Android 12 and later. NFiles brings local folders and Google Drive accounts together on a home screen you can rearrange.

**[Download 10.0 Stable](https://github.com/Navas4444/NFiles/releases/download/v10.0/NFiles-10.0.apk)** · [Source archive](NFiles-10.0-Source.zip) · [Apache 2.0](LICENSE)

## Inside NFiles

<p>
  <img src="home.webp" width="23%" alt="NFiles home with shortcuts, recent files, storage and utilities">
  <img src="gestures.jpg" width="23%" alt="Gesture Studio with Downloads selected">
  <img src="search.jpg" width="23%" alt="Search suggestions for files and dates">
  <img src="settings.jpg" width="23%" alt="NFiles settings in dark mode">
</p>

Screenshots captured on a Samsung Galaxy A53 during testing.

- Draw a gesture to open a folder you use often.
- Filter recent files by app and switch between list and timeline views.
- Choose which home sections appear and reorder them in Edit home.
- Search local files and optionally include connected Drive accounts.

## Storage in 10.0

A Google Workspace organization can share a storage pool. Displaying the shared total as your personal limit can make a nearly full account look empty. NFiles labels file usage as **Drive only** for managed accounts. Long-press the account and choose **Check Google storage** for the live total. Confirm the account in the browser.

## Source and build

The [source ZIP](NFiles-10.0-Source.zip) contains the editable NFiles Smali assembly used for 10.0, the build script, release notes, tests and license notices. This version was built by modifying an existing Android build at the assembly level. There is no corresponding Kotlin project for this revision. Resources, the compiled manifest and third-party dependencies come from the signed APK.

[DriveStoragePage.smali](DriveStoragePage.smali) opens the selected account's storage page. [StorageTest.smali](StorageTest.smali) exercises the quota and capacity formatting. Both are also in the archive.

1. Download the signed APK and unpack the source archive.
2. Install Python 3.10 or newer, Java and Apktool 2.11.1.
3. For custom builds, set NFILES_DRIVE_KEY to your own API key if you need the update feed. Configure Android OAuth for your own signing identity.
4. From the extracted directory run `python3 rebuild.py NFiles-10.0.apk apktool.jar`. Align the output using zipalign and sign it with your own test certificate before installation.

The public archive omits API and signing keys. With the release configuration, rebuilding the application code reproduced classes2.dex and classes4.dex byte for byte. A custom key changes the output.

## Verify the release

Package `com.navas.files` · Version 10.0 · Build 136 · Minimum Android API 31

| SHA-256 | Value |
| --- | --- |
| APK | `09113b80175d3e244f40a975c19a79559ede204c5ccfc142c48697cab7c548aa` |
| Signing certificate | `1d62c94c5ad457c1a57afbc7f5e92a43db440c77728b56fc9c2154cb1f896829` |
| Source ZIP | `89a627d04891faec4ee70ac96be264fa136f2174422f0e5e14bbb60da9d9fe0d` |

## License

Original NFiles code is licensed under the [Apache License 2.0](LICENSE). See [notices](NOTICE.txt) and the licenses directory inside the source archive for third-party terms.

NFiles is an independent project and is unaffiliated with Samsung or Google.
