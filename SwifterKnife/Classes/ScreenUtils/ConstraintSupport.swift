import UIKit

public typealias ConstraintBuilder = ArrayBuilder<NSLayoutConstraint>

public protocol ConstraintSupport {}
public struct SKConstraintMaker {
    public let son: UIView
    public let father: UIView
    
    
    public func heightEqualToSuperview() -> NSLayoutConstraint {
        son.heightAnchor.constraint(equalTo: father.heightAnchor)
    }
    public func widthEqualToSuperview() -> NSLayoutConstraint {
        son.widthAnchor.constraint(equalTo: father.widthAnchor)
    }
    
    public func heightEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.heightAnchor.constraint(equalToConstant: val)
    }
    public func widthEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.widthAnchor.constraint(equalToConstant: val)
    }
    
    public func topEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.topAnchor.constraint(equalTo: father.topAnchor, constant: val)
    }
    public func leadingEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.leadingAnchor.constraint(equalTo: father.leadingAnchor, constant: val)
    }
    public func trailingEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.trailingAnchor.constraint(equalTo: father.trailingAnchor, constant: val)
    }
    public func bottomEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        son.bottomAnchor.constraint(equalTo: father.bottomAnchor, constant: val)
    }
    
    public func centerXEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        if val == 0 {
            return son.centerXAnchor.constraint(equalTo: father.centerXAnchor)
        } else {
            return son.centerXAnchor.constraint(equalTo:  father.leadingAnchor, constant: val)
        }
    }
    public func centerYEqualTo(_ val: CGFloat) -> NSLayoutConstraint {
        if val == 0 {
            return son.centerYAnchor.constraint(equalTo: father.centerYAnchor)
        } else {
            return son.centerYAnchor.constraint(equalTo:  father.topAnchor, constant: val)
        }
    }
    public func centerEqualTo(_ val: CGFloat) -> [NSLayoutConstraint] {
        [centerXEqualTo(val), centerYEqualTo(val)]
    }
    
    public func horizontalEqualTo(_ val: CGFloat) -> [NSLayoutConstraint] {
        [leadingEqualTo(val), trailingEqualTo(-val)]
    }
    public func verticalEqualTo(_ val: CGFloat) -> [NSLayoutConstraint] {
        [topEqualTo(val), bottomEqualTo(-val)]
    }
    public func edgesEqualTo(_ val: CGFloat) -> [NSLayoutConstraint] {
        [topEqualTo(val), bottomEqualTo(-val), leadingEqualTo(val), trailingEqualTo(-val)]
    }
    
}
extension ConstraintSupport where Self: UIView {
    
    @discardableResult
    public func doConstraints(@ConstraintBuilder builder: (_ make: SKConstraintMaker) -> [NSLayoutConstraint]) -> [NSLayoutConstraint] {
        guard let superv = superview else {
            fatalError()
        }
        translatesAutoresizingMaskIntoConstraints = false
        let maker = SKConstraintMaker(son: self, father: superv)
        let res = builder(maker)
        NSLayoutConstraint.activate(res)
        return res
    }
}
extension UIView: ConstraintSupport {}
