import AppKit
let S=1024.0
let rep=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:1024,pixelsHigh:1024,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
NSGraphicsContext.saveGraphicsState();NSGraphicsContext.current=NSGraphicsContext(bitmapImageRep:rep)
func c(_ h:Int,_ a:Double=1)->NSColor{NSColor(deviceRed:Double(h>>16&255)/255,green:Double(h>>8&255)/255,blue:Double(h&255)/255,alpha:a)}
let bg=NSBezierPath(roundedRect:NSRect(x:100,y:100,width:824,height:824),xRadius:185,yRadius:185)
NSGradient(starting:c(0xFF7A45),ending:c(0xD81E5B))!.draw(in:bg,angle:-70)
// Tilted die with a play button in the middle and four corner pips
let t=NSAffineTransform();t.translateX(by:S/2,yBy:S/2);t.rotate(byDegrees:12);t.concat()
NSGraphicsContext.saveGraphicsState()
let sh=NSShadow();sh.shadowColor=c(0x5A0830,0.45);sh.shadowBlurRadius=50;sh.shadowOffset=NSSize(width:0,height:-24);sh.set()
c(0xFFF8F0).setFill();NSBezierPath(roundedRect:NSRect(x:-260,y:-260,width:520,height:520),xRadius:110,yRadius:110).fill()
NSGraphicsContext.restoreGraphicsState()
c(0x2B1330).setFill()
for x in [-165.0,165.0]{for y in [-165.0,165.0]{NSBezierPath(ovalIn:NSRect(x:x-42,y:y-42,width:84,height:84)).fill()}}
let p=NSBezierPath();p.move(to:NSPoint(x:-72,y:105));p.line(to:NSPoint(x:-72,y:-105));p.line(to:NSPoint(x:112,y:0));p.close()
p.lineJoinStyle = .round;p.lineWidth=44;c(0xE0245E).set();p.fill();p.stroke()
NSGraphicsContext.restoreGraphicsState()
try! rep.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:"icon.png"))
// Every size macOS wants, into the folder given as the first argument
if CommandLine.arguments.count>1{for s in [16,32,128,256,512]{for k in [1,2]{let n=s*k
let r=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:n,pixelsHigh:n,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
NSGraphicsContext.current=NSGraphicsContext(bitmapImageRep:r);NSGraphicsContext.current!.imageInterpolation = .high
rep.draw(in:NSRect(x:0,y:0,width:n,height:n));NSGraphicsContext.current!.flushGraphics()
try! r.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:CommandLine.arguments[1]+"/icon_\(s)x\(s)"+(k==2 ? "@2x":"")+".png"))}}}
