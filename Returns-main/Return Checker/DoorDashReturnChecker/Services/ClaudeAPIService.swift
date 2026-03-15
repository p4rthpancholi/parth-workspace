yes
import Foundation
import UIKit

class ClaudeAPIService {
    private let apiKey: String
    private let baseURL = "https://api.anthropic.com/v1/messages"
    private let model = "claude-sonnet-4-6"

    init() {
        if let apiKey = Bundle.main.object(forInfoDictionaryKey: "ANTHROPIC_API_KEY") as? String,
           apiKey != "YOUR_API_KEY_HERE" {
            self.apiKey = apiKey
        } else {
            self.apiKey = ""
            print("⚠️ Warning: Anthropic API key not configured. Please add your API key to Info.plist")
        }
    }

    func generateGenericItemName(upc: String) async throws -> String {
        guard !apiKey.isEmpty else { throw APIError.missingAPIKey }

        let prompt = """
        A barcode scan returned UPC: \(upc).
        Based on any knowledge of this UPC or its GS1 company prefix, provide a 2-4 word generic item description (e.g. "Wireless Headphones", "Smartphone", "Kitchen Appliance").
        If you cannot identify it, return the most plausible general product category.
        Respond with only the 2-4 word generic name, nothing else.
        """

        let textContent = ClaudeAPIRequest.Content(type: "text", source: nil, text: prompt)
        let request = ClaudeAPIRequest(
            model: model,
            maxTokens: 32,
            messages: [ClaudeAPIRequest.Message(role: "user", content: [textContent])]
        )
        let response = try await sendRequest(request)
        if let textBlock = response.content.first(where: { $0.type == "text" }),
           let text = textBlock.text {
            let cleaned = text.trimmingCharacters(in: .whitespacesAndNewlines)
            if !cleaned.isEmpty { return cleaned }
        }
        return "Scanned Item"
    }

    func generatePhotoInstructions(item: ReturnItem, isOpened: Bool) async throws -> [String] {
        guard !apiKey.isEmpty else {
            throw APIError.missingAPIKey
        }

        let itemLabel = item.brand.isEmpty ? item.itemName : "\(item.brand) \(item.itemName)"
        let prompt: String
        if isOpened {
            prompt = """
            A customer wants to return a \(itemLabel) that has already been opened. The return policy has two requirements: the item may not be used, and the item may not be damaged.

            Give exactly 3 photo instructions. The item is out of its packaging. Rules:
            - PHOTO 1: the single best view to confirm this is actually a \(itemLabel) — show the identifying feature (logo, model name, or distinctive shape) so the item identity can be verified
            - PHOTO 2: the single best angle to assess whether the item shows any signs of prior USE (e.g. wear patterns, operational marks, smudges specific to how this item is used)
            - PHOTO 3: the single best close-up to assess whether the item has any DAMAGE — pick the most damage-prone surface or part for this specific type of item (e.g. screen, connector ends, cable length, fabric surface)
            - Each photo must be achievable in ONE shot from ONE angle — do not ask to photograph multiple sides, multiple parts, or rotate the item
            - Each instruction is exactly 1 sentence, max 12 words
            - Name the specific surface or part to photograph and what to look for

            Respond with exactly 3 lines (nothing else):
            PHOTO 1: [instruction]
            PHOTO 2: [instruction]
            PHOTO 3: [instruction]
            """
        } else {
            prompt = """
            A customer wants to return a \(itemLabel) that is still sealed in its original packaging. The return policy has two requirements: the item may not be used, and the item may not be damaged.

            Give exactly 3 photo instructions to best verify this sealed item meets both requirements. Focus on the packaging. Rules:
            - PHOTO 1: the single best view of the package front showing the product name and model so the item can be confirmed as a \(itemLabel)
            - PHOTO 2: best single view to confirm the package seal or shrink wrap is fully intact and untampered
            - PHOTO 3: best single view to confirm the most vulnerable part of the packaging has no crushing, tears, or damage
            - Each photo must be achievable in ONE shot from ONE angle — do not ask to photograph multiple sides or check all edges
            - Each instruction is exactly 1 sentence, max 12 words
            - Name the specific part to photograph and what to look for

            Respond with exactly 3 lines (nothing else):
            PHOTO 1: [instruction]
            PHOTO 2: [instruction]
            PHOTO 3: [instruction]
            """
        }

        let textContent = ClaudeAPIRequest.Content(type: "text", source: nil, text: prompt)
        let request = ClaudeAPIRequest(
            model: model,
            maxTokens: 256,
            messages: [ClaudeAPIRequest.Message(role: "user", content: [textContent])]
        )
        let response = try await sendRequest(request)

        guard let textBlock = response.content.first(where: { $0.type == "text" }),
              let text = textBlock.text else {
            return fallbackPhotoInstructions(for: item.itemName, isOpened: isOpened)
        }

        let lines = text.components(separatedBy: "\n").filter { !$0.isEmpty }
        var instructions: [String] = []
        for line in lines {
            let prefixes = ["PHOTO 1:", "PHOTO 2:", "PHOTO 3:"]
            for prefix in prefixes {
                if line.hasPrefix(prefix) {
                    let instruction = line.replacingOccurrences(of: prefix, with: "").trimmingCharacters(in: .whitespaces)
                    if !instruction.isEmpty {
                        instructions.append(instruction)
                    }
                }
            }
        }

        if instructions.count == 3 {
            return instructions
        }
        return fallbackPhotoInstructions(for: item.itemName, isOpened: isOpened)
    }

    private func fallbackPhotoInstructions(for itemName: String, isOpened: Bool) -> [String] {
        if isOpened {
            let lowercased = itemName.lowercased()
            if lowercased.contains("cable") || lowercased.contains("charger") {
                return [
                    "Full length of cable showing no kinks, fraying, or damage",
                    "Both connector ends showing no bent pins or corrosion",
                    "Cable body showing no cuts, bends, or exposed wiring"
                ]
            }
            return [
                "Full view of the item showing no signs of prior use",
                "Close-up of the item showing no scratches, dents, or damage",
                "Any key detail specific to this item proving like-new condition"
            ]
        } else {
            let lowercased = itemName.lowercased()
            if lowercased.contains("cable") || lowercased.contains("charger") {
                return [
                    "Packaging label showing product name and model clearly",
                    "Sealed bag or box showing no tears or tampering",
                    "Packaging exterior showing no crushing or water damage"
                ]
            }
            return [
                "Product label and model name on packaging clearly visible",
                "All seals, tape, and shrink wrap fully intact and untampered",
                "Packaging exterior showing no crushing, tears, or damage"
            ]
        }
    }

    func assessReturnEligibility(item: ReturnItem, policy: StoreReturnPolicy, images: [UIImage], isOpened: Bool) async throws -> ReturnAssessmentResult {
        guard !apiKey.isEmpty else {
            throw APIError.missingAPIKey
        }

        guard !images.isEmpty else {
            throw APIError.noImages
        }

        let daysSincePurchase = Calendar.current.dateComponents([.day], from: item.datePurchased, to: Date()).day ?? 0
        let itemLabel = item.brand.isEmpty ? item.itemName : "\(item.brand) \(item.itemName)"

        let prompt: String
        if isOpened {
            prompt = """
            You are a return eligibility assessor. The customer has opened the packaging. Analyze the photos of the \(itemLabel) itself and determine return likelihood.

            Two return requirements:
            1. Item may not be used — must show no signs of prior use
            2. Item may not be damaged — no scratches, dents, fraying, cracks, or defects

            Days since purchase: \(daysSincePurchase) of \(policy.returnWindowDays) allowed.

            Look carefully at the photos for:
            - First, confirm the item in the photos is actually a \(itemLabel) — if it appears to be a different item entirely, rate it LOW immediately
            - Signs of prior use: wear patterns, smudges, scuffs, or evidence the item has been operated
            - Physical damage: cracks, dents, scratches, broken parts, frayed cables, bent connectors
            - For phones/tablets: screen scratches or cracks, back panel condition, port and button areas
            - For cables/chargers: kinks, fraying, bent pins, or exposed wiring along the full length
            - For clothing: stains, deodorant marks, stretched fabric, or pilling

            Assess the return likelihood as HIGH, MEDIUM, or LOW:
            HIGH = item confirmed to be the stated product, no clear signs of use, no clear signs of damage.
            MEDIUM = item appears to be the stated product but one minor concern about use or damage exists.
            LOW = item is not the stated product, OR clear signs of use detected, OR clear damage detected.

            Respond in this exact format (nothing else):
            LIKELIHOOD: [HIGH, MEDIUM, or LOW]
            BULLET: [one short observation, max 10 words]
            BULLET: [one short observation, max 10 words]
            BULLET: [one short observation, max 10 words]
            """
        } else {
            prompt = """
            You are a return eligibility assessor. The item is still in its original sealed packaging. Analyze the photos of the packaging and determine return likelihood.

            Two return requirements:
            1. Item may not be used — packaging must show no signs of having been opened
            2. Item may not be damaged — packaging must be undamaged and intact

            Days since purchase: \(daysSincePurchase) of \(policy.returnWindowDays) allowed.

            Look carefully at the photos for:
            - First, confirm the package in the photos is actually a \(itemLabel) — check the product label and model name. If it appears to be a different product, rate it LOW immediately
            - Signs of tampering: broken seals, re-taped edges, cut shrink wrap, opened flaps
            - Packaging damage: crushed corners, torn surfaces, water damage, major dents or creases
            - Missing or defaced labels that would prevent verification at the store

            Assess the return likelihood as HIGH, MEDIUM, or LOW:
            HIGH = package confirmed to be the stated product, seals fully intact with no signs of opening, packaging undamaged.
            MEDIUM = package appears to be the stated product but one minor concern about the seal or packaging condition exists.
            LOW = package is not the stated product, OR signs of tampering/opening detected, OR significant packaging damage detected.

            Respond in this exact format (nothing else):
            LIKELIHOOD: [HIGH, MEDIUM, or LOW]
            BULLET: [one short observation, max 10 words]
            BULLET: [one short observation, max 10 words]
            BULLET: [one short observation, max 10 words]
            """
        }

        let request = try createAPIRequest(images: images, prompt: prompt)
        let response = try await sendRequest(request)

        return parseResponse(response, itemName: item.itemName)
    }

    private func createAPIRequest(images: [UIImage], prompt: String) throws -> ClaudeAPIRequest {
        var contentBlocks: [ClaudeAPIRequest.Content] = []

        for image in images {
            guard let imageData = image.jpegData(compressionQuality: 0.8) else {
                throw APIError.imageProcessingFailed
            }

            let base64String = imageData.base64EncodedString()

            let imageContent = ClaudeAPIRequest.Content(
                type: "image",
                source: ClaudeAPIRequest.Content.ImageSource(
                    type: "base64",
                    mediaType: "image/jpeg",
                    data: base64String
                ),
                text: nil
            )
            contentBlocks.append(imageContent)
        }

        let textContent = ClaudeAPIRequest.Content(
            type: "text",
            source: nil,
            text: prompt
        )
        contentBlocks.append(textContent)

        return ClaudeAPIRequest(
            model: model,
            maxTokens: 1024,
            messages: [
                ClaudeAPIRequest.Message(role: "user", content: contentBlocks)
            ]
        )
    }

    private func sendRequest(_ apiRequest: ClaudeAPIRequest) async throws -> ClaudeAPIResponse {
        guard let url = URL(string: baseURL) else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")

        print("🔑 API Request - Model: \(apiRequest.model)")
        print("🔑 API Key (first 10 chars): \(String(apiKey.prefix(10)))")

        let encoder = JSONEncoder()
        request.httpBody = try encoder.encode(apiRequest)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("API Error Response: \(errorString)")
            }
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        return try decoder.decode(ClaudeAPIResponse.self, from: data)
    }

    private func parseResponse(_ response: ClaudeAPIResponse, itemName: String) -> ReturnAssessmentResult {
        guard let textContent = response.content.first(where: { $0.type == "text" }),
              let text = textContent.text else {
            return ReturnAssessmentResult(
                likelihood: .medium,
                bullets: ["Unable to process analysis"],
                estimatedRefundDays: nil,
                refundAmount: nil
            )
        }

        var likelihood: ReturnLikelihood = .medium
        if text.contains("LIKELIHOOD: HIGH") { likelihood = .high }
        else if text.contains("LIKELIHOOD: LOW") { likelihood = .low }

        var bullets: [String] = []
        for line in text.components(separatedBy: "\n") {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.hasPrefix("BULLET:") {
                let bullet = String(trimmed.dropFirst("BULLET:".count)).trimmingCharacters(in: .whitespaces)
                if !bullet.isEmpty { bullets.append(bullet) }
            }
        }
        if bullets.isEmpty { bullets = ["Assessment complete"] }

        let refundDays = likelihood == .high ? Int.random(in: 5...7) : nil
        let refundAmount = likelihood == .high ? estimatePrice(for: itemName) : nil

        return ReturnAssessmentResult(
            likelihood: likelihood,
            bullets: bullets,
            estimatedRefundDays: refundDays,
            refundAmount: refundAmount
        )
    }

    private func estimatePrice(for itemName: String) -> Double {
        let lowercased = itemName.lowercased()

        // Cables and chargers
        if lowercased.contains("cable") || lowercased.contains("charger") ||
           lowercased.contains("cord") || lowercased.contains("adapter") ||
           lowercased.contains("usb") || lowercased.contains("lightning") ||
           lowercased.contains("thunderbolt") || lowercased.contains("hdmi") {
            return Double.random(in: 19...79)
        }

        // Electronics
        if lowercased.contains("iphone 15") || lowercased.contains("iphone15") {
            return Double.random(in: 799...999)
        } else if lowercased.contains("iphone 14") || lowercased.contains("iphone14") {
            return Double.random(in: 599...799)
        } else if lowercased.contains("iphone") || lowercased.contains("phone") {
            return Double.random(in: 299...899)
        } else if lowercased.contains("laptop") || lowercased.contains("macbook") {
            return Double.random(in: 799...1999)
        } else if lowercased.contains("ipad") || lowercased.contains("tablet") {
            return Double.random(in: 329...899)
        } else if lowercased.contains("airpods") || lowercased.contains("headphone") || lowercased.contains("earbuds") {
            return Double.random(in: 99...349)
        } else if lowercased.contains("watch") {
            return Double.random(in: 199...799)
        } else if lowercased.contains("speaker") {
            return Double.random(in: 79...299)
        } else if lowercased.contains("camera") {
            return Double.random(in: 399...1499)
        } else if lowercased.contains("tv") || lowercased.contains("monitor") {
            return Double.random(in: 299...1299)
        } else if lowercased.contains("console") || lowercased.contains("playstation") || lowercased.contains("xbox") {
            return Double.random(in: 399...599)
        }

        // Clothing
        else if lowercased.contains("shoe") || lowercased.contains("sneaker") || lowercased.contains("boot") {
            return Double.random(in: 49...199)
        } else if lowercased.contains("jacket") || lowercased.contains("coat") {
            return Double.random(in: 59...249)
        } else if lowercased.contains("dress") {
            return Double.random(in: 39...149)
        } else if lowercased.contains("shirt") || lowercased.contains("blouse") {
            return Double.random(in: 19...89)
        } else if lowercased.contains("pants") || lowercased.contains("jeans") {
            return Double.random(in: 29...119)
        } else if lowercased.contains("sweater") || lowercased.contains("hoodie") {
            return Double.random(in: 29...99)
        } else if lowercased.contains("shorts") {
            return Double.random(in: 19...69)
        }

        // Beauty
        else if lowercased.contains("perfume") || lowercased.contains("cologne") {
            return Double.random(in: 49...149)
        } else if lowercased.contains("makeup") || lowercased.contains("foundation") || lowercased.contains("lipstick") {
            return Double.random(in: 19...79)
        } else if lowercased.contains("serum") || lowercased.contains("cream") || lowercased.contains("lotion") {
            return Double.random(in: 24...89)
        } else if lowercased.contains("shampoo") || lowercased.contains("conditioner") {
            return Double.random(in: 12...39)
        }

        // Tools & Hardware
        else if lowercased.contains("drill") || lowercased.contains("saw") {
            return Double.random(in: 79...299)
        } else if lowercased.contains("tool") || lowercased.contains("hammer") || lowercased.contains("wrench") {
            return Double.random(in: 19...99)
        }

        // Pet supplies
        else if lowercased.contains("pet food") || lowercased.contains("dog food") || lowercased.contains("cat food") {
            return Double.random(in: 24...79)
        } else if lowercased.contains("pet") || lowercased.contains("dog") || lowercased.contains("cat") {
            return Double.random(in: 14...59)
        }

        // Sporting goods
        else if lowercased.contains("bike") || lowercased.contains("bicycle") {
            return Double.random(in: 199...899)
        } else if lowercased.contains("weights") || lowercased.contains("dumbbell") {
            return Double.random(in: 29...199)
        } else if lowercased.contains("yoga") || lowercased.contains("mat") {
            return Double.random(in: 19...79)
        } else if lowercased.contains("ball") || lowercased.contains("bat") || lowercased.contains("racket") {
            return Double.random(in: 19...149)
        }

        // Generic fallback
        return Double.random(in: 29...149)
    }

    enum APIError: LocalizedError, Equatable {
        case missingAPIKey
        case noImages
        case imageProcessingFailed
        case invalidURL
        case invalidResponse
        case httpError(statusCode: Int)

        var errorDescription: String? {
            switch self {
            case .missingAPIKey:
                return "API key not configured. Please add your Anthropic API key to Info.plist"
            case .noImages:
                return "No images provided for analysis"
            case .imageProcessingFailed:
                return "Failed to process images"
            case .invalidURL:
                return "Invalid API URL"
            case .invalidResponse:
                return "Invalid response from API"
            case .httpError(let statusCode):
                return "HTTP error: \(statusCode)"
            }
        }
    }
}
