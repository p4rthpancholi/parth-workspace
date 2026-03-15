import SwiftUI

enum AppScreen {
    case initialSetup
    case storePolicy
    case camera
    case analysis
    case results
}

struct ContentView: View {
    @State private var currentScreen: AppScreen = .initialSetup
    @State private var returnItem: ReturnItem?
    @State private var storePolicy: StoreReturnPolicy?
    @State private var capturedImages: [UIImage] = []
    @State private var analysisResult: ReturnAssessmentResult?
    @State private var aiPhotoInstructions: [String] = []
    @State private var isItemOpened: Bool = false

    var body: some View {
        NavigationStack {
            Group {
                switch currentScreen {
                case .initialSetup:
                    InitialSetupView(onContinue: { item in
                        returnItem = item
                        storePolicy = StoreReturnPolicy.getPolicy(for: item.storeName)
                        currentScreen = .storePolicy
                    })

                case .storePolicy:
                    if let item = returnItem, let policy = storePolicy {
                        StorePolicyView(item: item, policy: policy, isItemOpened: $isItemOpened, onStartCamera: {
                            currentScreen = .camera
                        }, onBack: {
                            currentScreen = .initialSetup
                            resetState()
                        }, onPhotoInstructionsReady: { instructions in
                            aiPhotoInstructions = instructions
                        })
                    }

                case .camera:
                    if let item = returnItem, let policy = storePolicy {
                        SimpleCameraView(
                            item: item,
                            policy: policy,
                            photoInstructions: aiPhotoInstructions,
                            capturedImages: $capturedImages,
                            maxPhotos: policy.maxPhotos,
                            onComplete: {
                                currentScreen = .analysis
                            },
                            onCancel: {
                                currentScreen = .storePolicy
                                capturedImages = []
                            }
                        )
                    }

                case .analysis:
                    if let item = returnItem, let policy = storePolicy {
                        AnalysisView(
                            item: item,
                            policy: policy,
                            images: capturedImages,
                            isOpened: isItemOpened,
                            onComplete: { result in
                                analysisResult = result
                                currentScreen = .results
                            },
                            onError: {
                                currentScreen = .initialSetup
                                resetState()
                            }
                        )
                    }

                case .results:
                    if let result = analysisResult {
                        ResultsView(result: result, onStartNew: {
                            currentScreen = .initialSetup
                            resetState()
                        })
                    }
                }
            }
        }
    }

    private func resetState() {
        returnItem = nil
        storePolicy = nil
        capturedImages = []
        analysisResult = nil
        aiPhotoInstructions = []
        isItemOpened = false
    }
}

#Preview {
    ContentView()
}
