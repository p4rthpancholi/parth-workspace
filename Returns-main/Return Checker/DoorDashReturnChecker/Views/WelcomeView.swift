import SwiftUI

struct WelcomeView: View {
    let onStartAssessment: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            Image(systemName: "arrow.uturn.backward.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.red)

            VStack(spacing: 12) {
                Text("Returns")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("AI-powered return assessment")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }

            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "1.circle.fill")
                        .foregroundColor(.red)
                        .font(.title3)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Take photos")
                            .fontWeight(.semibold)
                        Text("Capture 3-5 photos of your item from different angles")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "2.circle.fill")
                        .foregroundColor(.red)
                        .font(.title3)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("AI Analysis")
                            .fontWeight(.semibold)
                        Text("Our system checks item condition against return policies")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "3.circle.fill")
                        .foregroundColor(.red)
                        .font(.title3)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Get Results")
                            .fontWeight(.semibold)
                        Text("Instant approval or denial with detailed reasoning")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray6))
            )

            Spacer()

            Button(action: onStartAssessment) {
                Text("Start Return Assessment")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
            }

            Text("Items must not be worn, damaged, or used")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(24)
    }
}

#Preview {
    WelcomeView(onStartAssessment: {})
}
