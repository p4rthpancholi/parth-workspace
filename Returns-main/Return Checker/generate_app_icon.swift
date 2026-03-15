#!/usr/bin/env swift

import AppKit
import Foundation

// MARK: - Configuration

let canvasPixels = 1024
let canvasSize = CGSize(width: CGFloat(canvasPixels), height: CGFloat(canvasPixels))

// Home screen: 38pt symbol in 88px container = 43.18% → scaled to 1024px = 442pt
// NSImage.SymbolConfiguration pointSize renders larger than pixel width — tuned to 365pt to hit ~43% coverage
let symbolPointSize: CGFloat = 365.0

// iOS system red: RGB(255, 59, 48)
let redColor = NSColor(
    calibratedRed: 255.0 / 255.0,
    green: 59.0 / 255.0,
    blue: 48.0 / 255.0,
    alpha: 1.0
)

let scriptDir = URL(fileURLWithPath: #file).deletingLastPathComponent().path
let outputPath = "\(scriptDir)/DoorDashReturnChecker/Assets.xcassets/AppIcon.appiconset/AppIcon.png"

// MARK: - Create bitmap rep (72 DPI → 1pt = 1px)

guard let bitmapRep = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: canvasPixels,
    pixelsHigh: canvasPixels,
    bitsPerSample: 8,
    samplesPerPixel: 4,
    hasAlpha: true,
    isPlanar: false,
    colorSpaceName: .calibratedRGB,
    bitmapFormat: .alphaFirst,
    bytesPerRow: 0,
    bitsPerPixel: 0
) else {
    print("ERROR: Failed to create NSBitmapImageRep")
    exit(1)
}

let canvas = NSImage(size: canvasSize)
canvas.addRepresentation(bitmapRep)

// MARK: - Draw

canvas.lockFocus()

// 1. Red background
redColor.setFill()
NSRect(origin: NSPoint.zero, size: canvasSize).fill()

// 2. Load and configure SF Symbol
guard let symbolImage = NSImage(
    systemSymbolName: "arrow.uturn.backward",
    accessibilityDescription: "Return arrow"
) else {
    canvas.unlockFocus()
    print("ERROR: Could not load SF Symbol 'arrow.uturn.backward'")
    exit(1)
}

let symbolConfig = NSImage.SymbolConfiguration(pointSize: symbolPointSize, weight: .bold)
guard let configuredSymbol = symbolImage.withSymbolConfiguration(symbolConfig) else {
    canvas.unlockFocus()
    print("ERROR: Could not apply symbol configuration")
    exit(1)
}

// 3. Create white-tinted version of the symbol
//    Technique: fill white, then use destinationIn to mask to the symbol shape
let symbolSize = configuredSymbol.size
let whiteSymbol = NSImage(size: symbolSize, flipped: false) { rect in
    NSColor.white.setFill()
    rect.fill()
    configuredSymbol.draw(
        in: rect,
        from: NSRect.zero,
        operation: NSCompositingOperation.destinationIn,
        fraction: 1.0,
        respectFlipped: false,
        hints: nil as [NSImageRep.HintKey: Any]?
    )
    return true
}

// 4. Center and draw on canvas
let centeredX = (canvasSize.width - symbolSize.width) / 2.0
let centeredY = (canvasSize.height - symbolSize.height) / 2.0
let destRect = NSRect(x: centeredX, y: centeredY, width: symbolSize.width, height: symbolSize.height)

whiteSymbol.draw(
    in: destRect,
    from: NSRect.zero,
    operation: NSCompositingOperation.sourceOver,
    fraction: 1.0,
    respectFlipped: false,
    hints: nil as [NSImageRep.HintKey: Any]?
)

canvas.unlockFocus()

// MARK: - Export PNG

guard let pngData = bitmapRep.representation(using: .png, properties: [:]) else {
    print("ERROR: Could not generate PNG data")
    exit(1)
}

let outputURL = URL(fileURLWithPath: outputPath)
do {
    try pngData.write(to: outputURL)
    print("SUCCESS: Icon written to \(outputPath)")
    print("Symbol: \(String(format: "%.0f", symbolSize.width)) x \(String(format: "%.0f", symbolSize.height)) pts")
    print("Coverage: \(String(format: "%.1f", symbolSize.width / canvasSize.width * 100))% of canvas (target ~43%)")
} catch {
    print("ERROR: Could not write file: \(error)")
    exit(1)
}
