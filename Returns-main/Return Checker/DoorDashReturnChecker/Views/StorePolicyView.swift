import SwiftUI

struct StorePolicyView: View {
    let item: ReturnItem
    let policy: StoreReturnPolicy
    @Binding var isItemOpened: Bool
    let onStartCamera: () -> Void
    let onBack: () -> Void
    let onPhotoInstructionsReady: ([String]) -> Void

    @State private var aiPhotoInstructions: [String]? = nil
    @State private var isLoadingInstructions: Bool = false
    private let apiService = ClaudeAPIService()

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Spacer(minLength: 8)

                // Item name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Item")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    HStack {
                        Image(systemName: "shippingbox.fill")
                            .foregroundColor(.red)
                        Text(item.brand.isEmpty ? item.itemName : "\(item.brand) \(item.itemName)")
                            .font(.body)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                }
                .padding(.horizontal)

                // Opened / Sealed toggle
                VStack(alignment: .leading, spacing: 8) {
                    Text("Package Status")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    Picker("Package Status", selection: $isItemOpened) {
                        Text("Sealed").tag(false)
                        Text("Opened").tag(true)
                    }
                    .pickerStyle(.segmented)
                }
                .padding(.horizontal)

                // Return policy
                VStack(alignment: .leading, spacing: 8) {
                    Text("Return Policy")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    VStack(alignment: .leading, spacing: 16) {
                        ForEach(Array(policy.policies.enumerated()), id: \.offset) { index, policyText in
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: "\(index + 1).circle.fill")
                                    .foregroundColor(.red)
                                    .font(.title3)

                                Text(policyText)
                                    .font(.body)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                }
                .padding(.horizontal)

                // Photo instructions
                VStack(alignment: .leading, spacing: 8) {
                    Text("Photo Instructions")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    if isLoadingInstructions {
                        HStack(spacing: 10) {
                            ProgressView().scaleEffect(0.85)
                            Text("Determining best photos for your item...")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemGray6)))
                    } else if let instructions = aiPhotoInstructions {
                        VStack(alignment: .leading, spacing: 14) {
                            ForEach(Array(instructions.enumerated()), id: \.offset) { index, instruction in
                                HStack(alignment: .top, spacing: 12) {
                                    Text("Photo \(index + 1)")
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(RoundedRectangle(cornerRadius: 6).fill(Color.blue))

                                    Text(instruction)
                                        .font(.subheadline)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color.blue.opacity(0.08)))

                        HStack(spacing: 4) {
                            Image(systemName: "sparkles")
                                .font(.caption2)
                                .foregroundColor(.blue)
                            Text("Photos tailored by AI to the return policy")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 16)

                Button(action: onStartCamera) {
                    Text("Start Camera")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                Spacer(minLength: 8)
            }
            .padding(.vertical, 16)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: onBack) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .fontWeight(.semibold)
                        Text("Back")
                    }
                    .foregroundColor(.red)
                }
            }
        }
        .task(id: isItemOpened) {
            isLoadingInstructions = true
            aiPhotoInstructions = nil
            let instructions: [String]
            if let aiInstructions = try? await apiService.generatePhotoInstructions(item: item, isOpened: isItemOpened) {
                instructions = aiInstructions
            } else {
                instructions = PhotoRequirement.getRequirements(for: item.itemName, policy: policy).instructions
            }
            aiPhotoInstructions = instructions
            isLoadingInstructions = false
            onPhotoInstructionsReady(instructions)
        }
    }
}

#Preview {
    NavigationStack {
        StorePolicyView(
            item: ReturnItem(itemName: "Phone", brand: "Apple", storeName: "Best Buy", datePurchased: Date()),
            policy: StoreReturnPolicy.getPolicy(for: "Best Buy"),
            isItemOpened: .constant(false),
            onStartCamera: {},
            onBack: {},
            onPhotoInstructionsReady: { _ in }
        )
    }
}

