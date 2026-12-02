#!/usr/bin/env swift
// Zero-dependency macOS PDF slide renderer (PDFKit + AppKit, 2x Retina PNG).
// Usage: swift render_pdf_slides.swift <input.pdf> <output_dir> [pages: all | 1,5,10-12] [scale: 2.0]

import Foundation
import PDFKit
import AppKit

let args = CommandLine.arguments
guard args.count >= 3 else {
    fputs("Usage: swift render_pdf_slides.swift <input.pdf> <output_dir> [all|1,5,10-12] [scale]\n", stderr)
    exit(1)
}

let pdfPath = args[1]
let outDir = args[2]
let spec = args.count >= 4 ? args[3] : "all"
let scale: CGFloat = args.count >= 5 ? CGFloat(Double(args[4]) ?? 2.0) : 2.0

let url = URL(fileURLWithPath: pdfPath)
guard let doc = PDFDocument(url: url) else {
    fputs("Failed to open PDF: \(pdfPath)\n", stderr)
    exit(1)
}

try FileManager.default.createDirectory(atPath: outDir, withIntermediateDirectories: true)

var pageIndices: [Int] = []
if spec == "all" {
    pageIndices = Array(0..<doc.pageCount)
} else {
    for part in spec.split(separator: ",") {
        let s = part.trimmingCharacters(in: .whitespaces)
        if s.contains("-") {
            let bounds = s.split(separator: "-").compactMap { Int($0) }
            if bounds.count == 2 {
                for p in bounds[0]...bounds[1] where p >= 1 && p <= doc.pageCount {
                    pageIndices.append(p - 1)
                }
            }
        } else if let p = Int(s), p >= 1 && p <= doc.pageCount {
            pageIndices.append(p - 1)
        }
    }
}

for idx in pageIndices {
    guard let page = doc.page(at: idx) else { continue }
    let bounds = page.bounds(for: .mediaBox)
    let w = Int(bounds.width * scale)
    let h = Int(bounds.height * scale)
    guard let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: w,
        pixelsHigh: h,
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .calibratedRGB,
        bytesPerRow: w * 4,
        bitsPerPixel: 32
    ) else {
        fputs("Failed to allocate bitmap for page \(idx + 1)\n", stderr)
        exit(1)
    }

    NSGraphicsContext.saveGraphicsState()
    guard let ctx = NSGraphicsContext(bitmapImageRep: rep) else { exit(1) }
    NSGraphicsContext.current = ctx
    NSColor.white.setFill()
    NSRect(x: 0, y: 0, width: w, height: h).fill()
    ctx.cgContext.scaleBy(x: scale, y: scale)
    page.draw(with: .mediaBox, to: ctx.cgContext)
    NSGraphicsContext.restoreGraphicsState()

    let outFile = URL(fileURLWithPath: outDir).appendingPathComponent(String(format: "slide_%02d.png", idx + 1))
    guard let pngData = rep.representation(using: .png, properties: [:]) else { exit(1) }
    try pngData.write(to: outFile)
    print("Rendered \(outFile.path)")
}
