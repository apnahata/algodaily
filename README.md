# AlgoDaily

**Practice picking the right algorithm for a coding interview, one question at a time.**

Read a short problem, choose an approach, and see which constraint makes it work. Start in the app or tap a question on your iPhone’s Lock Screen or Home Screen. When you’re ready to implement the full solution, open the original LeetCode problem from the explanation.

**1,005 exercises · 443 LeetCode problems · 20 topics · Offline on iPhone**

[Try a sample](#try-a-sample) · [Install on iPhone](#install-on-iphone) · [Browse the curriculum](Curriculum/REPORT.md)

## Try a sample

> You have a sorted array and a target sum. Find two distinct entries that add up to the target using constant extra space. If the sum of the smallest and largest remaining values is too low, which value can you safely rule out?

<details>
<summary>Reveal the approach</summary>

Move the left pointer right. The largest remaining value is already the best possible partner for the smallest one. If that pair falls short, every other pair using the smallest value falls short too. That’s what makes **two pointers** work here.

</details>

## How practice works

- **Strategy** asks you to choose an algorithm or construct an approach from the problem’s constraints.
- **Reasoning** digs into why an approach works, what breaks it, or what it costs.
- **Implementation** asks you to complete a key line or condition in Python.

**Mixed practice** draws from all topics and question types. It reveals the title and topic after you answer, so you get to recognize the pattern yourself. You can also focus on a single topic from the Practice menu or the Progress tab.

The app prioritizes due reviews and spaces out questions about the same underlying problem. Progress, streaks, cheat sheets, and optional daily reminders work offline. Learning history is stored on your device and can be exported as JSON.

## Install on iPhone

You’ll need a Mac with Xcode, an iPhone running iOS 17 or later, and an Apple Account. Install directly from Xcode using a free Personal Team.

1. Clone this repository and open [AlgoDaily.xcodeproj](AlgoDaily.xcodeproj) in Xcode. Add your Apple Account under **Xcode → Settings → Accounts**.
2. In the project’s **Build Settings**, find `BASE_ID`. For a new installation, set it in Debug and Release to a unique identifier such as `com.yourname.algodaily`. The widget uses the same identifier with `.prompts` appended. For an existing installation, keep your current identifier.
3. In **Signing & Capabilities**, enable automatic signing and select your Personal Team for both targets, **AlgoDaily** and **Prompts**.
4. Connect and unlock your iPhone, trust the Mac if prompted, and select the phone as the run destination. If Xcode asks, enable **Developer Mode** under **Settings → Privacy & Security** on the phone and follow the restart prompts.
5. Select the **AlgoDaily** scheme, press **⌘R**, and open the app once. If iOS prompts you to trust your developer identity, check **Settings → General → VPN & Device Management**.

Free Personal Team profiles expire after seven days. Rebuild over the installed copy using the same team and identifiers to keep your local progress. You can export a backup under **Progress → Export progress**. [Apple’s membership and provisioning details](https://developer.apple.com/support/compare-memberships/)

### Add a widget

- **Home Screen:** Enter edit mode, choose **Add Widget**, search for **AlgoDaily**, and pick the small or medium **Quick question** widget.
- **Lock Screen:** Touch and hold the unlocked Lock Screen, choose **Customize → Lock Screen**, and add the rectangular **AlgoDaily** widget below the clock.

Both widgets open the displayed question when tapped. AlgoDaily schedules a new prompt every 30 minutes. iOS controls the actual update timing. [WidgetKit refresh behavior](https://developer.apple.com/documentation/widgetkit/keeping-a-widget-up-to-date)

## Curriculum and development

The curriculum combines NeetCode 250, NeetCode 150, Blind 75, Grind 169, LeetCode Top Interview 150, LeetCode 75, and Striver’s A2Z. Questions use independently written summaries and explanations, and each underlying problem links back to LeetCode. [Coverage and validation report](Curriculum/REPORT.md) · [Source lists](Curriculum/sources.json)

The SwiftUI app and WidgetKit extension share the [topic files](Bank/). Each file pairs canonical problem metadata with widget previews and exercises. Keep review IDs stable when editing existing cards so updates preserve learning history.

Run the checks from the repository root:

```sh
python3 Tests/audit.py
python3 Tests/examples.py
swiftc Deck.swift Learning.swift Tests/main.swift -o /tmp/algodaily-checks
/tmp/algodaily-checks
```

## License

The app and widget code are available under the [MIT License](LICENSE). The
question bank and curriculum materials are outside the scope of that license.
