## Install

1. [Download **MergeFolders.dmg**](https://github.com/@REPO@/releases/download/v@VERSION@/MergeFolders.dmg) and open it. It runs on macOS 13 or later, on Apple silicon and Intel.
2. Drag **MergeFolders** onto **Applications**. If you are updating, quit the old app first and choose **Replace**.
3. Open it from Applications and click **Open Finder Extensions…** to switch on the menu.

If macOS blocks the app, close the message, go to **System Settings → Privacy & Security** and click **Open Anyway**. Still blocked? If you downloaded it from this page, run this in Terminal:

```
xattr -dr com.apple.quarantine /Applications/MergeFolders.app
```

Terminal only: `brew install Davin-X/tap/mergefolders`
