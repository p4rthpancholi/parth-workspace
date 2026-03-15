import SwiftUI

// MARK: - Gauge Component

private struct ReturnLikelihoodGauge: View {
    let level: ReturnLikelihood

    private let gaugeSize: CGFloat = 220
    private let trackWidth: CGFloat = 22

    private let lowColor  = Color(red: 0.86, green: 0.09, blue: 0.08)
    private let medColor  = Color(red: 0.79, green: 0.49, blue: 0.00)
    private let highColor = Color(red: 0.12, green: 0.65, blue: 0.31)

    // The full arc spans trim(from: 0, to: 2/3) + rotationEffect(150°).
    // This places the arc from ~8 o'clock to ~4 o'clock going through 12 o'clock.
    // Three equal zones: Low (0–2/9), Medium (2/9–4/9), High (4/9–2/3).

    var body: some View {
        ZStack {
            // Background track — full 240° arc, gray
            Circle()
                .trim(from: 0, to: 2.0 / 3.0)
                .stroke(Color.gray.opacity(0.18), style: StrokeStyle(lineWidth: trackWidth, lineCap: .butt))
                .frame(width: gaugeSize, height: gaugeSize)
                .rotationEffect(.degrees(150))

            // Low zone — red
            Circle()
                .trim(from: 0, to: 2.0 / 9.0)
                .stroke(lowColor.opacity(level == .low ? 1.0 : 0.25),
                        style: StrokeStyle(lineWidth: trackWidth, lineCap: .butt))
                .frame(width: gaugeSize, height: gaugeSize)
                .rotationEffect(.degrees(150))

            // Medium zone — amber
            Circle()
                .trim(from: 2.0 / 9.0, to: 4.0 / 9.0)
                .stroke(medColor.opacity(level == .medium ? 1.0 : 0.25),
                        style: StrokeStyle(lineWidth: trackWidth, lineCap: .butt))
                .frame(width: gaugeSize, height: gaugeSize)
                .rotationEffect(.degrees(150))

            // High zone — green
            Circle()
                .trim(from: 4.0 / 9.0, to: 2.0 / 3.0)
                .stroke(highColor.opacity(level == .high ? 1.0 : 0.25),
                        style: StrokeStyle(lineWidth: trackWidth, lineCap: .butt))
                .frame(width: gaugeSize, height: gaugeSize)
                .rotationEffect(.degrees(150))

            // Needle — triangle pointer, tip at the track, base at center hub
            Canvas { context, size in
                let cx = size.width / 2
                let cy = size.height / 2
                let angle = Angle.degrees(level.needleRotation - 90)
                let needleLength = gaugeSize * 0.36
                let halfBase: CGFloat = 5

                let tipX = cx + needleLength * cos(angle.radians)
                let tipY = cy + needleLength * sin(angle.radians)

                let perpAngle = angle.radians + .pi / 2
                let lx = cx + halfBase * cos(perpAngle)
                let ly = cy + halfBase * sin(perpAngle)
                let rx = cx - halfBase * cos(perpAngle)
                let ry = cy - halfBase * sin(perpAngle)

                var path = Path()
                path.move(to: CGPoint(x: tipX, y: tipY))
                path.addLine(to: CGPoint(x: lx, y: ly))
                path.addLine(to: CGPoint(x: rx, y: ry))
                path.closeSubpath()
                context.fill(path, with: .color(Color(uiColor: .label)))
            }
            .frame(width: gaugeSize, height: gaugeSize)
            .animation(.spring(response: 0.6, dampingFraction: 0.7), value: level.needleRotation)

            // Hub
            Circle()
                .fill(Color(uiColor: .systemBackground))
                .frame(width: 20, height: 20)
            Circle()
                .fill(Color(uiColor: .label))
                .frame(width: 13, height: 13)

            // Zone labels (Low / High) positioned near the arc ends
            HStack {
                Text("Low")
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(lowColor)
                Spacer()
                Text("High")
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(highColor)
            }
            .frame(width: gaugeSize * 0.62)
            .offset(y: gaugeSize * 0.38)
        }
        .frame(width: gaugeSize, height: gaugeSize)
    }
}

// MARK: - Results View

struct ResultsView: View {
    let result: ReturnAssessmentResult
    let onStartNew: () -> Void

    private var levelColor: Color {
        switch result.likelihood {
        case .low:    return Color(red: 0.86, green: 0.09, blue: 0.08)
        case .medium: return Color(red: 0.79, green: 0.49, blue: 0.00)
        case .high:   return Color(red: 0.12, green: 0.65, blue: 0.31)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Spacer().frame(height: 8)

                // Gauge
                ReturnLikelihoodGauge(level: result.likelihood)

                // Level label
                Text(result.likelihood.label)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(levelColor)

                // Subtitle
                Text(subtitleText)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)

                // Bullet points
                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 8) {
                        Image(systemName: "sparkles")
                            .foregroundColor(.red)
                            .font(.subheadline)
                        Text("AI Assessment")
                            .font(.headline)
                    }
                    .padding(.bottom, 12)

                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(result.bullets, id: \.self) { bullet in
                            HStack(alignment: .top, spacing: 10) {
                                Circle()
                                    .fill(levelColor)
                                    .frame(width: 7, height: 7)
                                    .padding(.top, 5)
                                Text(bullet)
                                    .font(.subheadline)
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray6))
                )


                // Disclaimer
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "info.circle")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.top, 1)
                    Text("This is an AI estimate — final return eligibility is determined by the store.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 4)

                Button(action: onStartNew) {
                    Text("Start New Assessment")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(12)
                }
            }
            .padding(24)
        }
    }

    private var subtitleText: String {
        switch result.likelihood {
        case .low:
            return "This item may not meet the return requirements based on the photos."
        case .medium:
            return "Return acceptance may vary. Bring any original packaging and receipts."
        case .high:
            return "This item looks like a strong candidate for return."
        }
    }
}

// MARK: - Previews

#Preview("High") {
    ResultsView(
        result: ReturnAssessmentResult(
            likelihood: .high,
            bullets: [
                "Item appears in like-new, unopened condition",
                "No visible damage or signs of use",
                "Original packaging and seals intact"
            ],
            estimatedRefundDays: 5,
            refundAmount: 89.99
        ),
        onStartNew: {}
    )
}

#Preview("Medium") {
    ResultsView(
        result: ReturnAssessmentResult(
            likelihood: .medium,
            bullets: [
                "Item shows minor wear consistent with handling",
                "Packaging is open but otherwise intact",
                "All accessories appear to be present"
            ],
            estimatedRefundDays: nil,
            refundAmount: nil
        ),
        onStartNew: {}
    )
}

#Preview("Low") {
    ResultsView(
        result: ReturnAssessmentResult(
            likelihood: .low,
            bullets: [
                "Item shows clear signs of use and wear",
                "Visible scratches on main surfaces",
                "Original packaging is missing or damaged"
            ],
            estimatedRefundDays: nil,
            refundAmount: nil
        ),
        onStartNew: {}
    )
}
