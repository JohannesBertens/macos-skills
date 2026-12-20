// Archive Apple Terminal colors through AppKit to preserve the intended sRGB space.
import AppKit

let input = try JSONDecoder().decode(
  [String].self, from: FileHandle.standardInput.readDataToEndOfFile())
var result: [String: Data] = [:]
for hex in input {
  guard hex.count == 7, hex.first == "#", let value = UInt32(hex.dropFirst(), radix: 16) else {
    exit(2)
  }
  let color = NSColor(
    srgbRed: CGFloat(value >> 16) / 255,
    green: CGFloat((value >> 8) & 255) / 255,
    blue: CGFloat(value & 255) / 255, alpha: 1)
  let data = try NSKeyedArchiver.archivedData(withRootObject: color, requiringSecureCoding: true)
  guard
    let copy = try NSKeyedUnarchiver.unarchivedObject(ofClass: NSColor.self, from: data)?
      .usingColorSpace(.sRGB),
    abs(copy.redComponent - color.redComponent) < 0.0001,
    abs(copy.greenComponent - color.greenComponent) < 0.0001,
    abs(copy.blueComponent - color.blueComponent) < 0.0001
  else { exit(3) }
  result[hex] = data
}
FileHandle.standardOutput.write(try JSONEncoder().encode(result))
