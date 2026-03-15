import AVFoundation
import UIKit
import SwiftUI

class CameraManager: NSObject, ObservableObject {
    @Published var capturedImage: UIImage?
    @Published var isSessionRunning = false
    @Published var permissionGranted = false

    private let session = AVCaptureSession()
    private let photoOutput = AVCapturePhotoOutput()
    private let sessionQueue = DispatchQueue(label: "camera.session.queue")

    var previewLayer: AVCaptureVideoPreviewLayer?

    override init() {
        super.init()
    }

    func checkPermissions() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            permissionGranted = true
            setupCaptureSession()
        case .notDetermined:
            requestPermission()
        default:
            permissionGranted = false
        }
    }

    private func requestPermission() {
        AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
            DispatchQueue.main.async {
                self?.permissionGranted = granted
                if granted {
                    self?.setupCaptureSession()
                }
            }
        }
    }

    private func setupCaptureSession() {
        print("📷 Setting up capture session...")

        // Create preview layer FIRST on main thread
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.previewLayer = AVCaptureVideoPreviewLayer(session: self.session)
            self.previewLayer?.videoGravity = .resizeAspectFill
            print("📷 Preview layer created")
        }

        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            self.session.beginConfiguration()

            // Set session preset
            if self.session.canSetSessionPreset(.photo) {
                self.session.sessionPreset = .photo
                print("📷 Session preset set to photo")
            }

            guard let videoDevice = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back) else {
                print("❌ Failed to get video device")
                self.session.commitConfiguration()
                return
            }
            print("📷 Video device found: \(videoDevice.localizedName)")

            do {
                let videoInput = try AVCaptureDeviceInput(device: videoDevice)

                if self.session.canAddInput(videoInput) {
                    self.session.addInput(videoInput)
                    print("📷 Video input added")
                }

                if self.session.canAddOutput(self.photoOutput) {
                    self.session.addOutput(self.photoOutput)
                    print("📷 Photo output added")
                }

                self.session.commitConfiguration()
                print("📷 Session configuration committed")

                // Start the session right away
                if !self.session.isRunning {
                    self.session.startRunning()
                    DispatchQueue.main.async {
                        self.isSessionRunning = true
                        print("✅ Camera session STARTED")
                    }
                }
            } catch {
                print("❌ Error setting up camera: \(error)")
                self.session.commitConfiguration()
            }
        }
    }

    func startSession() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            if !self.session.isRunning {
                self.session.startRunning()
                DispatchQueue.main.async {
                    self.isSessionRunning = true
                    print("Camera session started")
                }
            }
        }
    }

    func stopSession() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            if self.session.isRunning {
                self.session.stopRunning()
                DispatchQueue.main.async {
                    self.isSessionRunning = false
                    print("Camera session stopped")
                }
            }
        }
    }

    func capturePhoto() {
        print("Capture photo called")
        let settings = AVCapturePhotoSettings()

        // Ensure we're on the session queue
        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            if self.session.isRunning {
                self.photoOutput.capturePhoto(with: settings, delegate: self)
                print("Photo capture initiated")
            } else {
                print("Cannot capture: session not running")
            }
        }
    }
}

extension CameraManager: AVCapturePhotoCaptureDelegate {
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        if let error = error {
            print("Error capturing photo: \(error)")
            return
        }

        guard let imageData = photo.fileDataRepresentation(),
              let image = UIImage(data: imageData) else {
            print("Failed to get image data")
            return
        }

        print("Photo captured successfully")
        DispatchQueue.main.async {
            self.capturedImage = image
        }
    }
}

struct CameraPreview: UIViewRepresentable {
    @ObservedObject var cameraManager: CameraManager

    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        return view
    }

    func updateUIView(_ uiView: PreviewView, context: Context) {
        if let previewLayer = cameraManager.previewLayer {
            uiView.setPreviewLayer(previewLayer)
        }
    }
}

class PreviewView: UIView {
    private var previewLayer: AVCaptureVideoPreviewLayer?

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .black
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setPreviewLayer(_ layer: AVCaptureVideoPreviewLayer) {
        if previewLayer != layer {
            print("📺 Setting preview layer in view")
            previewLayer?.removeFromSuperlayer()
            previewLayer = layer
            layer.frame = bounds
            self.layer.insertSublayer(layer, at: 0)
            print("📺 Preview layer added to view, bounds: \(bounds)")
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        previewLayer?.frame = bounds
    }
}
