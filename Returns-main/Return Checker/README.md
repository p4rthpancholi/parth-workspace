# Returns

An iOS mobile app that uses Claude Vision AI to assess whether retail items meet return policy requirements.

## Features

- 📸 **Multi-angle photo capture** - Take 3-5 photos of items from different angles
- 🤖 **AI-powered analysis** - Claude Vision API analyzes item condition
- ✅ **Instant approval/denial** - Get immediate feedback on return eligibility
- 📋 **Detailed reasoning** - Understand why items are approved or denied
- 🎨 **Clean, intuitive UI** - Modern SwiftUI interface with red color scheme
- 🔴 **Bold branding** - Red theme throughout the app

## Return Policy Checks

The app analyzes items for:
- Wear and tear
- Damage or defects
- Signs of use
- Original packaging integrity
- Tag presence
- Overall resellable condition

## Prerequisites

- macOS with Xcode 15.0 or later
- iOS 16.0+ deployment target
- Anthropic API key ([Get one here](https://console.anthropic.com))
- Apple Developer account (for device deployment)

## Setup Instructions

### 1. Get Your Anthropic API Key

1. Go to [https://console.anthropic.com](https://console.anthropic.com)
2. Sign up or log in
3. Navigate to API Keys section
4. Create a new API key
5. Copy the key (you'll need it in step 3)

### 2. Open the Project

```bash
cd DoorDashReturnChecker
open DoorDashReturnChecker.xcodeproj
```

This will launch Xcode with the project.

### 3. Configure Your API Key

1. In Xcode, open `DoorDashReturnChecker/Info.plist`
2. Find the key `ANTHROPIC_API_KEY`
3. Replace `YOUR_API_KEY_HERE` with your actual Anthropic API key

**Important:** Never commit your API key to version control. For production apps, use secure key management solutions.

### 4. Configure Code Signing

1. In Xcode, select the project in the navigator
2. Select the "DoorDashReturnChecker" target
3. Go to the "Signing & Capabilities" tab
4. Select your development team from the dropdown
5. Xcode will automatically manage provisioning profiles

If you don't have a team:
- For simulator testing: Leave "Team" as "None"
- For device testing: Sign up for Apple Developer Program ($99/year)

## Building and Running

### Running on iOS Simulator

1. In Xcode, select a simulator from the scheme selector (e.g., "iPhone 15 Pro")
2. Press `Cmd + R` or click the Play button
3. The simulator will launch and run the app

**Note:** Camera functionality is limited in the simulator. You can still test the UI flow, but photo capture won't work fully.

### Running on Physical Device

1. Connect your iPhone or iPad via USB
2. Trust the device if prompted
3. In Xcode, select your device from the scheme selector
4. Press `Cmd + R` or click the Play button
5. On first run, you may need to trust the developer certificate:
   - Go to Settings > General > VPN & Device Management
   - Tap your developer certificate
   - Tap "Trust"

### Building for Release

1. In Xcode menu: Product > Archive
2. Wait for the archive to complete
3. The Organizer window will open
4. Select your archive and click "Distribute App"
5. Choose distribution method:
   - **TestFlight**: Internal/external testing
   - **App Store**: Public release
   - **Ad Hoc**: Limited device distribution
   - **Development**: Install on registered devices

## Project Structure

```
DoorDashReturnChecker/
├── DoorDashReturnChecker.xcodeproj/    # Xcode project file
├── DoorDashReturnChecker/              # Source code
│   ├── DoorDashReturnCheckerApp.swift  # App entry point
│   ├── ContentView.swift               # Main navigation controller
│   ├── Views/                          # UI screens
│   │   ├── WelcomeView.swift          # Landing screen
│   │   ├── CameraView.swift           # Photo capture interface
│   │   ├── AnalysisView.swift         # Loading/processing screen
│   │   └── ResultsView.swift          # Approval/denial display
│   ├── Services/                       # Business logic
│   │   ├── ClaudeAPIService.swift     # API integration
│   │   └── CameraManager.swift        # Camera handling
│   ├── Models/                         # Data structures
│   │   └── Models.swift               # App models
│   ├── Assets.xcassets/               # Images and colors
│   └── Info.plist                     # App configuration
└── README.md                           # This file
```

## Usage

1. Launch the app
2. Tap "Start Return Assessment"
3. Grant camera permissions when prompted
4. Take 3-5 photos of your item from different angles
5. Tap "Next" when done
6. Wait for AI analysis (takes 5-10 seconds)
7. Review the approval/denial decision

## Troubleshooting

### "API key not configured" Error

**Solution:** Add your Anthropic API key to Info.plist as described in Setup step 3.

### Camera Not Working

**Simulator:** Camera hardware simulation is limited. Test on a physical device.

**Device:** Check that camera permissions are granted:
- Settings > Returns > Camera > Enable

### Code Signing Issues

**"No signing certificate found"**
- Xcode > Preferences > Accounts > Add your Apple ID
- Select your team in Signing & Capabilities

**"Provisioning profile doesn't include device"**
- Register your device in Apple Developer portal
- Regenerate provisioning profile in Xcode

### Build Fails

**"Swift Compiler Error"**
- Clean build folder: Product > Clean Build Folder (Cmd + Shift + K)
- Restart Xcode

**"Module not found"**
- Check that all files are included in the target
- File Inspector > Target Membership > Check "DoorDashReturnChecker"

### API Request Fails

- Verify API key is correct
- Check internet connection
- Ensure API key has sufficient credits
- Check Anthropic API status page

## Technical Details

### Dependencies

This is a native iOS app with **no external dependencies**. All functionality uses:
- SwiftUI (UI framework)
- AVFoundation (Camera)
- Foundation (Networking)

### API Integration

- **Endpoint:** `https://api.anthropic.com/v1/messages`
- **Model:** Claude 3.5 Sonnet
- **Image Format:** JPEG, base64-encoded
- **Max Tokens:** 1024 per request

### Performance

- Image compression: 80% JPEG quality
- Analysis time: ~5-10 seconds per assessment
- Supports up to 5 images per assessment

## Cost Estimates

Anthropic Claude Vision API pricing (as of 2026):
- Input: ~$3 per 1M tokens
- Output: ~$15 per 1M tokens
- Images: ~$1.20 per 1K images (varies by resolution)

**Estimated cost per assessment:** $0.01 - $0.05

## Deployment to Production

### App Store Submission Checklist

- [ ] Configure production API key management
- [ ] Add app icons (1024x1024 and all required sizes)
- [ ] Add launch screen
- [ ] Configure App Store metadata
- [ ] Add privacy policy for data collection
- [ ] Test on multiple devices and iOS versions
- [ ] Submit for App Store Review

### Security Considerations

For production deployment:
1. **Never hardcode API keys** - Use secure key storage (Keychain)
2. **Implement a backend proxy** - API calls should go through your server
3. **Rate limiting** - Prevent abuse of API calls
4. **User authentication** - Verify users before allowing assessments
5. **Audit logging** - Track all API usage

## Known Limitations

- Simulator has limited camera functionality
- API key stored in Info.plist (not secure for production)
- No offline mode
- Limited to 5 photos per assessment
- English language only

## Future Enhancements

- [ ] Backend API proxy for secure key management
- [ ] User authentication and history
- [ ] Multiple language support
- [ ] Offline mode with cached results
- [ ] Integration with actual DoorDash return flow
- [ ] Receipt scanning and item matching
- [ ] Batch assessment for multiple items

## Support

For issues or questions:
1. Check this README's Troubleshooting section
2. Review Xcode build logs
3. Check Anthropic API documentation
4. Contact your development team

## License

This is a prototype application. Add appropriate licensing before production use.

---

**Built with Claude Code** 🤖
