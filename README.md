# AirliftStyle

A SwiftUI UI prototype with Functions and Account tabs.

## Build an unsigned IPA using GitHub Actions
1. Upload the contents of this folder to the root of your GitHub repository.
2. Open the repository's **Actions** tab.
3. Select **Build unsigned IPA** and press **Run workflow** (or push a commit to `main`).
4. When the run completes, open it and download the `AirliftStyle-unsigned-IPA` artifact.
5. Extract the artifact ZIP to get `AirliftStyle-unsigned.ipa`.
6. Import that IPA into GBox and sign/install using your own certificate inside GBox.

## Important
- The switches are local UI preferences only. They do not inject code, modify Free Fire, change aim, or alter game behavior.
- This workflow creates an unsigned IPA package. GBox must successfully sign it with a compatible certificate/profile.
- Never upload your `.p12`, private key, or certificate password to this repository or share them in chat.
- This project is a starter prototype and has not been validated on your specific device/iOS release.
