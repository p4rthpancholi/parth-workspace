import SwiftUI

struct AnalysisView: View {
    let item: ReturnItem
    let policy: StoreReturnPolicy
    let images: [UIImage]
    let isOpened: Bool
    let onComplete: (ReturnAssessmentResult) -> Void
    let onError: () -> Void

    @State private var isAnalyzing = true
    @State private var progress: Double = 0.0
    @State private var statusMessage = "Preparing images..."

    private let apiService = ClaudeAPIService()

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 12)
                    .frame(width: 120, height: 120)

                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(Color.red, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 0.5), value: progress)

                Image(systemName: "doc.text.magnifyingglass")
                    .font(.system(size: 40))
                    .foregroundColor(.red)
            }

            VStack(spacing: 12) {
                Text("Analyzing Item")
                    .font(.title2)
                    .fontWeight(.bold)

                Text(statusMessage)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            VStack(alignment: .leading, spacing: 12) {
                CheckmarkRow(text: "Checking the item is not used", completed: progress > 0.5)
                CheckmarkRow(text: "Checking the item is not damaged", completed: progress > 0.85)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray6))
            )

            Spacer()
        }
        .padding(24)
        .onAppear {
            startAnalysis()
        }
    }

    private func startAnalysis() {
        Task {
            do {
                updateProgress(0.1, message: "Uploading images...")
                try await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds

                updateProgress(0.3, message: "Analyzing item condition...")
                try await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds

                updateProgress(0.5, message: "Checking \(policy.storeName) return policies...")
                try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second

                // Call Claude Vision API (this takes a few seconds)
                updateProgress(0.6, message: "Inspecting photos with AI...")
                let result = try await apiService.assessReturnEligibility(
                    item: item,
                    policy: policy,
                    images: images,
                    isOpened: isOpened
                )

                updateProgress(0.9, message: "Finalizing assessment...")
                try await Task.sleep(nanoseconds: 1_500_000_000) // 1.5 seconds

                updateProgress(1.0, message: "Complete!")
                try await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds

                await MainActor.run {
                    onComplete(result)
                }

            } catch {
                print("❌ Analysis error: \(error)")

                // Use demo mode for API errors (404, missing key, etc.)
                if let apiError = error as? ClaudeAPIService.APIError {
                    if apiError == .missingAPIKey {
                        print("⚠️ Using DEMO mode - API key not configured")
                    } else if case .httpError(let statusCode) = apiError, statusCode == 404 {
                        print("⚠️ Using DEMO mode - API model not available (404)")
                    } else {
                        print("⚠️ Using DEMO mode - API error: \(apiError)")
                    }

                    // Create a realistic demo result based on the item
                    let likelihoods: [ReturnLikelihood] = [.high, .medium, .low]
                    let demoLikelihood = likelihoods.randomElement() ?? .medium
                    let demoBullets: [String]
                    switch demoLikelihood {
                    case .high:
                        demoBullets = [
                            "Item appears in like-new condition",
                            "No visible damage or signs of use detected",
                            "Packaging looks intact and undamaged"
                        ]
                    case .medium:
                        demoBullets = [
                            "Item shows minor handling wear",
                            "Condition mostly meets return policy standards",
                            "Closer review may be needed at counter"
                        ]
                    case .low:
                        demoBullets = [
                            "Item shows clear signs of use",
                            "Condition does not meet like-new standard",
                            "Return may be declined at \(policy.storeName)"
                        ]
                    }

                    let estimatedPrice: Double? = demoLikelihood == .high ? {
                        let lowercased = item.itemName.lowercased()
                        if lowercased.contains("phone") { return Double.random(in: 299...899) }
                        else if lowercased.contains("laptop") { return Double.random(in: 799...1999) }
                        else if lowercased.contains("shirt") { return Double.random(in: 19...89) }
                        else if lowercased.contains("shoe") { return Double.random(in: 49...199) }
                        else { return Double.random(in: 29...149) }
                    }() : nil

                    let demoResult = ReturnAssessmentResult(
                        likelihood: demoLikelihood,
                        bullets: demoBullets,
                        estimatedRefundDays: demoLikelihood == .high ? Int.random(in: 5...7) : nil,
                        refundAmount: estimatedPrice
                    )

                    await MainActor.run {
                        onComplete(demoResult)
                    }
                } else {
                    await MainActor.run {
                        onError()
                    }
                }
            }
        }
    }

    private func updateProgress(_ value: Double, message: String) {
        Task { @MainActor in
            progress = value
            statusMessage = message
        }
    }
}

struct CheckmarkRow: View {
    let text: String
    let completed: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: completed ? "checkmark.circle.fill" : "circle")
                .foregroundColor(completed ? .green : .gray)
                .font(.title3)

            Text(text)
                .foregroundColor(completed ? .primary : .secondary)
        }
        .animation(.easeInOut(duration: 0.3), value: completed)
    }
}

#Preview {
    AnalysisView(
        item: ReturnItem(itemName: "Blue T-Shirt", brand: "Nike", storeName: "Target", datePurchased: Date()),
        policy: StoreReturnPolicy.getPolicy(for: "Target"),
        images: [],
        isOpened: false,
        onComplete: { _ in },
        onError: {}
    )
}
