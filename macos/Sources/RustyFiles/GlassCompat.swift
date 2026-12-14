import AppKit

/// Su macOS 26 il vetro è `NSGlassEffectView`. Su macOS 15 quella classe non
/// esiste: questa copia ha lo stesso nome e gli stessi membri usati dall'app,
/// ma disegna una sfocatura di sistema (`NSVisualEffectView`).
class NSGlassEffectView: NSVisualEffectView {
    enum Style { case regular, clear }

    var cornerRadius: CGFloat = 0 { didSet { aggiorna() } }
    var style: Style = .regular { didSet { aggiorna() } }

    private var contenuto: NSView?
    var contentView: NSView? {
        get { contenuto }
        set {
            contenuto?.removeFromSuperview()
            contenuto = newValue
            if let v = newValue {
                v.frame = bounds
                v.autoresizingMask = [.width, .height]
                addSubview(v)
            }
        }
    }

    override init(frame: NSRect) {
        super.init(frame: frame)
        prepara()
    }

    convenience init() { self.init(frame: .zero) }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        prepara()
    }

    private func prepara() {
        blendingMode = .behindWindow
        state = .followsWindowActiveState
        wantsLayer = true
        aggiorna()
    }

    override func layout() {
        super.layout()
        aggiorna()
    }

    private func aggiorna() {
        material = style == .clear ? .hudWindow : .popover
        layer?.cornerRadius = cornerRadius
        layer?.masksToBounds = true
    }
}
