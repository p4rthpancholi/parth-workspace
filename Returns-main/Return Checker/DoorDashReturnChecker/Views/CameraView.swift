import SwiftUI

struct CameraView: View {
    @StateObject private var cameraManager = CameraManager()
    @Binding var capturedImages: [UIImage]
    let onComplete: () -> Void
    let onCancel: () -> Void

    private let maxPhotos = 5
    private let minPhotos = 3

    var body: some View {
        ZStack {
            if cameraManager.permissionGranted {
                cameraContentView
            } else {
                permissionDeniedView
            }
        }
        .onAppear {
            cameraManager.checkPermissions()
        }
        .onDisappear {
            cameraManager.stopSession()
        }
        .onChange(of: cameraManager.capturedImage) { newValue in
            if let image = newValue {
                capturedImages.append(image)
                cameraManager.capturedImage = nil
            }
        }
    }

    private var cameraContentView: some View {
        ZStack {
            CameraPreview(cameraManager: cameraManager)
                .ignoresSafeArea()

            VStack {
                headerView
                Spacer()
                thumbnailScrollView
                controlsView
            }
        }
    }

    private var headerView: some View {
        HStack {
            Button(action: onCancel) {
                Image(systemName: "xmark")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Circle().fill(Color.black.opacity(0.5)))
            }

            Spacer()

            Text("\(capturedImages.count)/\(maxPhotos) photos")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Capsule().fill(Color.black.opacity(0.5)))

            Spacer()

            Button(action: {
                if capturedImages.count >= minPhotos {
                    onComplete()
                }
            }) {
                Text("Next")
                    .font(.headline)
                    .foregroundColor(capturedImages.count >= minPhotos ? .white : .gray)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(capturedImages.count >= minPhotos ? Color.red : Color.gray.opacity(0.3)))
            }
            .disabled(capturedImages.count < minPhotos)
        }
        .padding()
    }

    private var thumbnailScrollView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Array(capturedImages.enumerated()), id: \.offset) { index, image in
                    ZStack(alignment: .topTrailing) {
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 12))

                        Button(action: {
                            capturedImages.remove(at: index)
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.white)
                                .background(Circle().fill(Color.black.opacity(0.5)))
                        }
                        .offset(x: 5, y: -5)
                    }
                }
            }
            .padding(.horizontal)
        }
        .frame(height: 100)
        .opacity(capturedImages.isEmpty ? 0 : 1)
    }

    private var controlsView: some View {
        VStack(spacing: 16) {
            Text(instructionText)
                .font(.subheadline)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 8).fill(Color.black.opacity(0.5)))

            Button(action: {
                if capturedImages.count < maxPhotos {
                    cameraManager.capturePhoto()
                }
            }) {
                ZStack {
                    Circle()
                        .stroke(Color.white, lineWidth: 4)
                        .frame(width: 70, height: 70)

                    Circle()
                        .fill(capturedImages.count < maxPhotos ? Color.white : Color.gray)
                        .frame(width: 60, height: 60)
                }
            }
            .disabled(capturedImages.count >= maxPhotos)
        }
        .padding(.bottom, 40)
    }

    private var instructionText: String {
        if capturedImages.isEmpty {
            return "Take photos from different angles\nMinimum \(minPhotos) photos required"
        } else if capturedImages.count < minPhotos {
            return "Take \(minPhotos - capturedImages.count) more photo\(minPhotos - capturedImages.count == 1 ? "" : "s")"
        } else if capturedImages.count < maxPhotos {
            return "Looking good! Add more or tap Next"
        } else {
            return "Maximum photos reached. Tap Next to continue"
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
                    .foregroundColor(.blue)
            }
        }
        .padding()
    }
}

#Preview {
    CameraView(capturedImages: .constant([]), onComplete: {}, onCancel: {})
}
