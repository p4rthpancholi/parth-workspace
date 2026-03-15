import Foundation
import UIKit

// Best Buy return policy stored locally — sourced from bestbuy.com/site/help-topics/return-exchange-policy
struct BestBuyReturnPolicy {
    static let fullPolicyText = """
    BEST BUY RETURN & EXCHANGE POLICY

    RETURN WINDOWS:
    - Standard customers: 15 days from date of receipt for most products
    - My Best Buy Plus™ / My Best Buy Total™ members: 60 days from date of receipt
    - Cell phones, cellular tablets, mobile hotspots, and cellular wearables: 14 days (all members)
    - The return period begins the day you receive the product

    CONDITION REQUIREMENTS:
    - Items must be returned in like-new condition
    - Items that are damaged, unsanitary, dented, scratched, or missing major contents may be denied
    - All accessories and original packaging must be included with the return
    - If accessories or packaging are missing, Best Buy may deny the return OR deduct the value of missing items from the refund

    CONNECTED & WI-FI DEVICES:
    - All personal data must be removed from the device before return
    - Device must be signed out of and unlinked from all cloud accounts (iCloud, Google Account, Samsung Account, etc.)
    - Device must be unpaired from all other devices (Bluetooth, Find My, etc.)

    NON-RETURNABLE / EXCEPTIONS:
    - Final Sale merchandise cannot be returned under any circumstances
    - Opened physical software, movies, music, and video games: exchange only for identical item
    - Digital content and redeemed redemption codes are non-refundable once used
    - Hazardous materials and items that have been consumed or installed may not be returnable
    """
}

struct ReturnItem {
    let itemName: String
    let brand: String
    let storeName: String
    let datePurchased: Date
}

struct PhotoRequirement {
    let instructions: [String]

    static func getRequirements(for itemName: String, policy: StoreReturnPolicy) -> PhotoRequirement {
        let lowercasedItem = itemName.lowercased()
        let photoCount = policy.maxPhotos

        // Analyze policy requirements to determine optimal photos
        let needsUnopened = policy.policies.contains { $0.lowercased().contains("unopened") }
        let needsUnused = policy.policies.contains { $0.lowercased().contains("unused") }
        let needsTags = policy.policies.contains { $0.lowercased().contains("tags") }
        let needsPackaging = policy.policies.contains { $0.lowercased().contains("packaging") }

        // Cables, chargers, and adapters
        if lowercasedItem.contains("cable") || lowercasedItem.contains("charger") ||
           lowercasedItem.contains("cord") || lowercasedItem.contains("adapter") ||
           lowercasedItem.contains("usb") || lowercasedItem.contains("lightning") ||
           lowercasedItem.contains("thunderbolt") || lowercasedItem.contains("hdmi") {
            return PhotoRequirement(instructions: [
                "Original sealed packaging with no tears or tampering",
                "Full length of cable/charger showing no kinks, fraying, or damage",
                "Brand label and product name on packaging clearly visible"
            ])
        }

        // Electronics (phones, laptops, tablets, cameras, etc.)
        if lowercasedItem.contains("phone") || lowercasedItem.contains("laptop") ||
           lowercasedItem.contains("tablet") || lowercasedItem.contains("camera") ||
           lowercasedItem.contains("headphone") || lowercasedItem.contains("speaker") ||
           lowercasedItem.contains("watch") || lowercasedItem.contains("ipad") ||
           lowercasedItem.contains("airpods") || lowercasedItem.contains("earbud") ||
           lowercasedItem.contains("tv") || lowercasedItem.contains("monitor") ||
           lowercasedItem.contains("console") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    "Full view of sealed box showing no tampering or damage",
                    "All original accessories visible in packaging or alongside box",
                    "Serial number label and any protective films still intact"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    "Sealed box showing unopened condition",
                    "Serial number label clearly visible"
                ])
            }
        }

        // Clothing and apparel
        if lowercasedItem.contains("shirt") || lowercasedItem.contains("pants") ||
           lowercasedItem.contains("dress") || lowercasedItem.contains("jacket") ||
           lowercasedItem.contains("shoe") || lowercasedItem.contains("sweater") ||
           lowercasedItem.contains("jeans") || lowercasedItem.contains("coat") ||
           lowercasedItem.contains("hoodie") || lowercasedItem.contains("shorts") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    needsTags ? "Close-up of price tags and brand labels still attached" : "Item laid flat showing front with no wear",
                    "Inside label and care tag clearly visible",
                    "Full view showing no wrinkles, stains, or deodorant marks"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    needsTags ? "Price tags and labels attached" : "Item showing unworn condition",
                    "Close-up of fabric showing no pilling or wear"
                ])
            }
        }

        // Beauty products
        if lowercasedItem.contains("makeup") || lowercasedItem.contains("lipstick") ||
           lowercasedItem.contains("foundation") || lowercasedItem.contains("serum") ||
           lowercasedItem.contains("cream") || lowercasedItem.contains("perfume") ||
           lowercasedItem.contains("lotion") || lowercasedItem.contains("shampoo") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    needsUnopened ? "Sealed cellophane wrap intact with no tears" : "Product showing minimal use",
                    "Close-up of safety seal unbroken",
                    "Expiration date and product label clearly readable"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    needsUnopened ? "Sealed packaging completely intact" : "Product showing condition",
                    "Label and expiration date visible"
                ])
            }
        }

        // Tools and hardware
        if lowercasedItem.contains("tool") || lowercasedItem.contains("drill") ||
           lowercasedItem.contains("hammer") || lowercasedItem.contains("saw") ||
           lowercasedItem.contains("wrench") || lowercasedItem.contains("screwdriver") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    "Item from the front",
                    "Item in original packaging",
                    "Close-up showing unused condition"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    "Item in packaging",
                    "Item showing unused condition"
                ])
            }
        }

        // Pet supplies
        if lowercasedItem.contains("pet") || lowercasedItem.contains("dog") ||
           lowercasedItem.contains("cat") || lowercasedItem.contains("food") ||
           lowercasedItem.contains("toy") || lowercasedItem.contains("collar") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    "Product from the front",
                    "Seal showing unopened",
                    "Product label and packaging"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    "Product showing unopened seal",
                    "Product label visible"
                ])
            }
        }

        // Sporting goods
        if lowercasedItem.contains("ball") || lowercasedItem.contains("bat") ||
           lowercasedItem.contains("racket") || lowercasedItem.contains("bike") ||
           lowercasedItem.contains("weights") || lowercasedItem.contains("yoga") {
            if photoCount >= 3 {
                return PhotoRequirement(instructions: [
                    "Item from the front",
                    "Tags or labels attached",
                    "Item showing unused condition"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    "Item with tags attached",
                    "Item showing unused condition"
                ])
            }
        }

        // Generic fallback - focus on policy requirements
        if photoCount >= 3 {
            if needsUnopened {
                return PhotoRequirement(instructions: [
                    "Sealed packaging showing no tampering",
                    "All seals and safety wraps intact",
                    "Product label and contents untouched"
                ])
            } else if needsTags {
                return PhotoRequirement(instructions: [
                    "Original tags and labels attached",
                    "Close-up of price tag and barcode",
                    "Item showing unworn/unused condition"
                ])
            } else if needsPackaging {
                return PhotoRequirement(instructions: [
                    "Item in original box with all materials",
                    "Packaging intact with no damage",
                    "Item and accessories all present"
                ])
            } else {
                return PhotoRequirement(instructions: [
                    "Full view of item showing condition",
                    needsUnused ? "Close-up proving unused" : "Any labels or documentation",
                    "Item from another angle showing quality"
                ])
            }
        } else {
            return PhotoRequirement(instructions: [
                needsUnopened ? "Sealed packaging intact" : needsTags ? "Tags attached" : "Item showing condition",
                needsPackaging ? "Original packaging present" : "Item proving policy compliance"
            ])
        }
    }
}

struct StoreReturnPolicy {
    let storeName: String
    let policies: [String]
    let maxPhotos: Int
    let returnWindowDays: Int

    func daysRemaining(from purchaseDate: Date) -> Int {
        let daysSince = Calendar.current.dateComponents([.day], from: purchaseDate, to: Date()).day ?? 0
        return returnWindowDays - daysSince
    }

    static func getPolicy(for store: String) -> StoreReturnPolicy {
        switch store {
        case "Best Buy":
            return StoreReturnPolicy(
                storeName: "Best Buy",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 3,
                returnWindowDays: 15
            )

        case "Home Depot":
            return StoreReturnPolicy(
                storeName: "Home Depot",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 3,
                returnWindowDays: 90
            )

        case "Sephora":
            return StoreReturnPolicy(
                storeName: "Sephora",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 2,
                returnWindowDays: 60
            )

        case "Dick's Sporting Goods":
            return StoreReturnPolicy(
                storeName: "Dick's Sporting Goods",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 3,
                returnWindowDays: 60
            )

        case "Petco":
            return StoreReturnPolicy(
                storeName: "Petco",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 2,
                returnWindowDays: 30
            )

        case "Old Navy":
            return StoreReturnPolicy(
                storeName: "Old Navy",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 3,
                returnWindowDays: 30
            )

        case "Michael's":
            return StoreReturnPolicy(
                storeName: "Michael's",
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 2,
                returnWindowDays: 60
            )

        default:
            return StoreReturnPolicy(
                storeName: store,
                policies: [
                    "Item may not be used",
                    "Item may not be damaged"
                ],
                maxPhotos: 3,
                returnWindowDays: 30
            )
        }
    }
}

enum ReturnLikelihood {
    case low, medium, high

    var label: String {
        switch self {
        case .low: return "Low Likelihood"
        case .medium: return "Medium Likelihood"
        case .high: return "High Likelihood"
        }
    }

    var needleRotation: Double {
        switch self {
        case .low: return -90
        case .medium: return 0
        case .high: return 90
        }
    }
}

struct ReturnAssessmentResult {
    let likelihood: ReturnLikelihood
    let bullets: [String]
    let estimatedRefundDays: Int?
    let refundAmount: Double?
}

struct ClaudeAPIRequest: Codable {
    let model: String
    let maxTokens: Int
    let messages: [Message]

    enum CodingKeys: String, CodingKey {
        case model
        case maxTokens = "max_tokens"
        case messages
    }

    struct Message: Codable {
        let role: String
        let content: [Content]
    }

    struct Content: Codable {
        let type: String
        let source: ImageSource?
        let text: String?

        struct ImageSource: Codable {
            let type: String
            let mediaType: String
            let data: String

            enum CodingKeys: String, CodingKey {
                case type
                case mediaType = "media_type"
                case data
            }
        }
    }
}

struct ClaudeAPIResponse: Codable {
    let id: String
    let type: String
    let role: String
    let content: [ContentBlock]
    let model: String
    let stopReason: String?
    let usage: Usage

    enum CodingKeys: String, CodingKey {
        case id, type, role, content, model
        case stopReason = "stop_reason"
        case usage
    }

    struct ContentBlock: Codable {
        let type: String
        let text: String?
    }

    struct Usage: Codable {
        let inputTokens: Int
        let outputTokens: Int

        enum CodingKeys: String, CodingKey {
            case inputTokens = "input_tokens"
            case outputTokens = "output_tokens"
        }
    }
}

enum ReturnPolicyViolation: String {
    case worn = "Item shows signs of wear or use"
    case damaged = "Item is damaged or has defects"
    case used = "Item has been used or opened"
    case packagingMissing = "Original packaging or tags are missing"
    case altered = "Item has been altered or modified"
    case acceptable = "Item meets return policy requirements"
}
