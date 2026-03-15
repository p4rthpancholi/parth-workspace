import SwiftUI

struct SimpleCameraView: View {
    let item: ReturnItem
    let policy: StoreReturnPolicy
    let photoInstructions: [String]
    @StateObject private var cameraManager = CameraManager()
    @Binding var capturedImages: [UIImage]
    let maxPhotos: Int
    let onComplete: () -> Void
    let onCancel: () -> Void

    @State private var showPreview = false
    @State private var latestImage: UIImage?

    private var currentInstruction: String {
        let instructions = photoInstructions.isEmpty
            ? PhotoRequirement.getRequirements(for: item.itemName, policy: policy).instructions
            : photoInstructions
        if capturedImages.count < instructions.count {
            return instructions[capturedImages.count]
        }
        return "Complete all photos"
    }

    var body: some View {
        ZStack {
            if cameraManager.permissionGranted {
                cameraContentView
            } else {
                permissionDeniedView
            }
        }
        .onAppear {
            print("📱 SimpleCameraView appeared")
            cameraManager.checkPermissions()
        }
        .onDisappear {
            cameraManager.stopSession()
        }
        .onChange(of: cameraManager.capturedImage) { newValue in
            if let image = newValue {
                // Haptic feedback on photo capture
                let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
                impactFeedback.impactOccurred()

                capturedImages.append(image)
                latestImage = image
                cameraManager.capturedImage = nil
                showPreview = true

                // Auto-dismiss preview after 1.5 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    showPreview = false

                    // If we've reached max photos, complete
                    if capturedImages.count >= maxPhotos {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            onComplete()
                        }
                    }
                }
            }
        }
    }

    private var cameraContentView: some View {
        ZStack {
            // Full-screen camera preview
            CameraPreview(cameraManager: cameraManager)
                .ignoresSafeArea()

            // Minimal UI overlay
            VStack {
                // Top bar with minimal buttons
                HStack {
                    Button(action: {
                        onCancel()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                    }

                    Spacer()

                    // Photo counter
                    Text("\(capturedImages.count)/\(maxPhotos)")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.3), radius: 2)
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

                // Current photo instruction
                if capturedImages.count < maxPhotos && !showPreview {
                    VStack(spacing: 8) {
                        Text("Photo \(capturedImages.count + 1) of \(maxPhotos)")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .fill(Color.red)
                            )

                        Text(currentInstruction)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.black.opacity(0.6))
                            )
                    }
                    .padding(.top, 12)
                }

                Spacer()

                // Bottom controls - iPhone style
                VStack(spacing: 12) {
                    // Row of captured photos
                    if !capturedImages.isEmpty && !showPreview {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(Array(capturedImages.enumerated()), id: \.offset) { index, image in
                                    Image(uiImage: image)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 60, height: 60)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 8)
                                                .stroke(Color.white, lineWidth: 2)
                                        )
                                        .overlay(
                                            VStack {
                                                HStack {
                                                    Spacer()
                                                    Text("\(index + 1)")
                                                        .font(.caption2)
                                                        .fontWeight(.bold)
                                                        .foregroundColor(.white)
                                                        .padding(4)
                                                        .background(Circle().fill(Color.red))
                                                }
                                                Spacer()
                                            }
                                            .padding(4)
                                        )
                                }
                            }
                            .padding(.horizontal, 30)
                        }
                        .frame(height: 70)
                    }

                    // Controls bar
                    ZStack {
                        // Black gradient background for controls
                        LinearGradient(
                            gradient: Gradient(colors: [Color.black.opacity(0), Color.black.opacity(0.7)]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 140)

                        HStack(spacing: 0) {
                            Spacer()
                                .frame(width: 100)

                            Spacer()

                            // Center: Capture button
                            Button(action: {
                                print("📸 Capture button tapped")
                                if capturedImages.count < maxPhotos {
                                    cameraManager.capturePhoto()
                                } else {
                                    print("⚠️ Max photos reached")
                                }
                            }) {
                                ZStack {
                                    Circle()
                                        .strokeBorder(Color.white, lineWidth: 5)
                                        .frame(width: 75, height: 75)

                                    Circle()
                                        .fill(capturedImages.count < maxPhotos ? Color.white : Color.gray.opacity(0.5))
                                        .frame(width: 63, height: 63)
                                }
                            }
                            .disabled(capturedImages.count >= maxPhotos || showPreview)

                            Spacer()

                            // Right: Done checkmark
                            if capturedImages.count > 0 && capturedImages.count <= maxPhotos {
                                Button(action: {
                                    onComplete()
                                }) {
                                    ZStack {
                                        Circle()
                                            .fill(Color.red)
                                            .frame(width: 45, height: 45)

                                        Image(systemName: "checkmark")
                                            .font(.system(size: 22, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                }
                                .frame(width: 100)
                            } else {
                                Spacer()
                                    .frame(width: 100)
                            }
                        }
                        .padding(.horizontal, 30)
                        .padding(.bottom, 30)
                    }
                }
            }
            .ignoresSafeArea(edges: .bottom)

            // AI analyzing effect when photo is taken
            if showPreview {
                ZStack {
                    // White flash
                    Color.white
                        .ignoresSafeArea()
                        .opacity(0.8)
                        .transition(.opacity)

                    // Scanning gradient effect
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.red.opacity(0.0),
                            Color.red.opacity(0.6),
                            Color.red.opacity(0.0)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea()
                    .offset(y: showPreview ? 400 : -400)
                    .animation(.linear(duration: 0.8), value: showPreview)

                    // AI Analyzing text
                    VStack {
                        Spacer()

                        HStack(spacing: 8) {
                            Image(systemName: "brain.head.profile")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)

                            Text("AI Analyzing")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.red)
                                .shadow(color: .red.opacity(0.5), radius: 10)
                        )
                        .scaleEffect(showPreview ? 1.1 : 0.8)
                        .opacity(showPreview ? 1.0 : 0.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: showPreview)

                        Spacer()
                            .frame(height: 150)
                    }
                }
                .transition(.opacity)
                .animation(.easeOut(duration: 0.1), value: showPreview)
            }
        }
    }

    private var permissionDeniedView: some View {
        VStack(spacing: 20) {
            Image(systemName: "camera.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            Text("Camera Access Required")
                .font(.title2)
                .fontWeight(.bold)

            Text("Please enable camera access in Settings to take photos of your items.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button(action: {
                if let settingsUrl = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(settingsUrl)
                }
            }) {
                Text("Open Settings")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
            }

            Button(action: onCancel) {
                Text("Cancel")
                    .font(.headline)
                    .foregroundColor(.red)
            }
        }
        .padding()
    }
}

#Preview {
    SimpleCameraView(
        item: ReturnItem(itemName: "Phone", brand: "Apple", storeName: "Best Buy", datePurchased: Date()),
        policy: StoreReturnPolicy.getPolicy(for: "Best Buy"),
        photoInstructions: ["Capture the front of the phone showing screen condition.", "Photograph the back panel for scratches or dents.", "Show all ports and buttons for any wear."],
        capturedImages: .constant([]),
        maxPhotos: 3,
        onComplete: {},
        onCancel: {}
    )
}
