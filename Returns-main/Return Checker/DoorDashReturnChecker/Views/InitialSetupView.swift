import SwiftUI
import VisionKit

// MARK: - Barcode Scanner

struct BarcodeScannerView: UIViewControllerRepresentable {
    let onBarcodeScanned: (String) -> Void
    @Environment(\.dismiss) private var dismiss

    func makeCoordinator() -> Coordinator {
        Coordinator(onBarcodeScanned: onBarcodeScanned, dismiss: dismiss)
    }

    func makeUIViewController(context: Context) -> DataScannerViewController {
        let scanner = DataScannerViewController(
            recognizedDataTypes: [.barcode(symbologies: [.upce, .ean8, .ean13, .code128])],
            qualityLevel: .accurate,
            recognizesMultipleItems: false,
            isHighlightingEnabled: true
        )
        scanner.delegate = context.coordinator
        return scanner
    }

    func updateUIViewController(_ uiViewController: DataScannerViewController, context: Context) {
        try? uiViewController.startScanning()
    }

    class Coordinator: NSObject, DataScannerViewControllerDelegate {
        let onBarcodeScanned: (String) -> Void
        let dismiss: DismissAction
        private var hasScanned = false

        init(onBarcodeScanned: @escaping (String) -> Void, dismiss: DismissAction) {
            self.onBarcodeScanned = onBarcodeScanned
            self.dismiss = dismiss
        }

        func dataScanner(_ dataScanner: DataScannerViewController, didAdd addedItems: [RecognizedItem], allItems: [RecognizedItem]) {
            guard !hasScanned else { return }
            for item in addedItems {
                if case .barcode(let barcode) = item, let value = barcode.payloadStringValue {
                    hasScanned = true
                    dataScanner.stopScanning()
                    onBarcodeScanned(value)
                    dismiss()
                    return
                }
            }
        }
    }
}

// MARK: - Best Buy Product Lookup

struct BestBuyProduct {
    let name: String
    let manufacturer: String
    let category: ElectronicsCategory
}

class BestBuyProductService {
    private let apiKey: String

    init() {
        if let key = Bundle.main.object(forInfoDictionaryKey: "BEST_BUY_API_KEY") as? String,
           key != "YOUR_BEST_BUY_API_KEY_HERE" {
            self.apiKey = key
        } else {
            self.apiKey = ""
        }
    }

    func lookupProduct(upc: String) async -> BestBuyProduct? {
        // Try Best Buy API first (requires configured API key)
        if !apiKey.isEmpty, let product = await lookupBestBuy(upc: upc) {
            return product
        }
        // Fallback: UPC Item DB (free, no key required)
        return await lookupUPCItemDB(upc: upc)
    }

    private func lookupBestBuy(upc: String) async -> BestBuyProduct? {
        let urlString = "https://api.bestbuy.com/v1/products(upc=\(upc))?apiKey=\(apiKey)&format=json&show=name,manufacturer,categoryPath"
        guard let url = URL(string: urlString),
              let (data, response) = try? await URLSession.shared.data(from: url),
              (response as? HTTPURLResponse)?.statusCode == 200,
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let products = json["products"] as? [[String: Any]],
              let first = products.first else { return nil }

        let name = first["name"] as? String ?? ""
        let manufacturer = first["manufacturer"] as? String ?? ""
        let categoryPath = (first["categoryPath"] as? [[String: Any]] ?? []).compactMap { $0["name"] as? String }
        guard !name.isEmpty else { return nil }
        return BestBuyProduct(name: name, manufacturer: manufacturer, category: mapCategory(categoryPath))
    }

    private func lookupUPCItemDB(upc: String) async -> BestBuyProduct? {
        guard let url = URL(string: "https://api.upcitemdb.com/prod/trial/lookup?upc=\(upc)"),
              let (data, response) = try? await URLSession.shared.data(from: url),
              (response as? HTTPURLResponse)?.statusCode == 200,
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let items = json["items"] as? [[String: Any]],
              let first = items.first else { return nil }

        let name = first["title"] as? String ?? ""
        let brand = first["brand"] as? String ?? ""
        let category = first["category"] as? String ?? ""
        guard !name.isEmpty else { return nil }
        return BestBuyProduct(name: name, manufacturer: brand, category: mapCategory([category]))
    }

    private func mapCategory(_ names: [String]) -> ElectronicsCategory {
        let combined = names.joined(separator: " ").lowercased()
        if combined.contains("cell phone") || combined.contains("smartphone") { return .phone }
        if combined.contains("cable") || combined.contains("charger") || combined.contains("adapter") { return .cable }
        if combined.contains("headphone") || combined.contains("earbud") || combined.contains("speaker") { return .headphones }
        if combined.contains("tablet") || combined.contains("ipad") { return .tablet }
        if combined.contains("laptop") || combined.contains("notebook") || combined.contains("computer") { return .laptop }
        return .other
    }
}

// MARK: - Electronics Category

enum ElectronicsCategory: String, CaseIterable, Identifiable {
    case phone = "Phone"
    case cable = "Cable / Charger"
    case headphones = "Headphones / Earbuds"
    case tablet = "Tablet"
    case laptop = "Laptop"
    case other = "Other Electronics"

    var id: String { rawValue }
}

struct BestBuyLogoView: View {
    var body: some View {
        HStack(spacing: 8) {
            Text("BEST BUY")
                .font(.system(size: 20, weight: .black, design: .default))
                .foregroundColor(.white)
                .kerning(0.5)
            ZStack {
                Image(systemName: "tag.fill")
                    .font(.system(size: 17))
                    .foregroundColor(Color(red: 1.0, green: 0.87, blue: 0.0))
                    .rotationEffect(.degrees(135))
                    .offset(x: 0, y: 1)
            }
            .padding(.leading, 2)
            Spacer()
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .background(Color(red: 0.0, green: 0.27, blue: 0.75))
        .cornerRadius(14)
    }
}

struct InitialSetupView: View {
    let onContinue: (ReturnItem) -> Void

    @State private var isShowingScanner: Bool = false
    @State private var isLookingUpProduct: Bool = false

    private let storeName = "Best Buy"
    private let productService = BestBuyProductService()
    private let apiService = ClaudeAPIService()

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // App logo mark + branding
            VStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(Color.red)
                        .frame(width: 88, height: 88)
                    Image(systemName: "arrow.uturn.backward")
                        .font(.system(size: 38, weight: .bold))
                        .foregroundColor(.white)
                }

                Text("Return Check")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(spacing: 2) {
                    Text("Created by Andre Jacobovitz")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("Last Updated: March 2026")
                        .font(.caption)
                        .foregroundColor(Color(UIColor.tertiaryLabel))
                }
            }

            Spacer().frame(height: 48)

            // Scan barcode button (sole CTA)
            Button(action: { isShowingScanner = true }) {
                HStack(spacing: 8) {
                    if isLookingUpProduct {
                        ProgressView().scaleEffect(0.9).tint(.white)
                        Text("Looking up product…")
                            .font(.headline)
                            .foregroundColor(.white)
                    } else {
                        Text("Scan Barcode")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(RoundedRectangle(cornerRadius: 14).fill(Color.red))
            }
            .disabled(isLookingUpProduct)
            .padding(.horizontal, 24)

            Spacer()
        }
        .sheet(isPresented: $isShowingScanner) {
            BarcodeScannerView { upc in
                isLookingUpProduct = true
                Task {
                    let itemName: String
                    let brand: String
                    if let product = await productService.lookupProduct(upc: upc) {
                        itemName = product.name
                        brand = product.manufacturer
                    } else {
                        itemName = (try? await apiService.generateGenericItemName(upc: upc)) ?? "Scanned Item"
                        brand = ""
                    }
                    isLookingUpProduct = false
                    let item = ReturnItem(
                        itemName: itemName,
                        brand: brand,
                        storeName: storeName,
                        datePurchased: Date()
                    )
                    onContinue(item)
                }
            }
        }
    }
}

#Preview {
    InitialSetupView(onContinue: { _ in })
}
