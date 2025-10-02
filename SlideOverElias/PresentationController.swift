//
//  PresentationController.swift
//  SlideOverElias
//
//  Created by Elias Ferreira on 12/12/20.
//

import UIKit

class PresentationController: UIPresentationController {

  let blurEffectView: UIVisualEffectView!
  var tapGestureRecognizer = UITapGestureRecognizer()
  var proportion: CGFloat

  override init(presentedViewController: UIViewController, presenting presentingViewController: UIViewController?) {
    let blurEffect = UIBlurEffect(style: .dark)
    blurEffectView = UIVisualEffectView(effect: blurEffect)
    proportion = 0.6
    super.init(presentedViewController: presentedViewController, presenting: presentingViewController)
    tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(dismissController))
    blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    blurEffectView.isUserInteractionEnabled = true
    blurEffectView.addGestureRecognizer(tapGestureRecognizer)
  }

  override var frameOfPresentedViewInContainerView: CGRect {
    CGRect(
      origin: CGPoint(x: 0, y: containerView!.frame.height * (1 - proportion)),
      size: CGSize(
        width: containerView!.frame.width,
        height: containerView!.frame.height * proportion
      )
    )
  }

  override func presentationTransitionWillBegin() {
    blurEffectView.alpha = 0
    containerView?.addSubview(blurEffectView)
    presentedViewController.transitionCoordinator?.animate(alongsideTransition: { (UIViewControllerTransitionCoordinatorContext) in
      self.blurEffectView.alpha = 0.7
    }, completion: nil)
  }

  override func dismissalTransitionWillBegin() {
    presentedViewController.transitionCoordinator?.animate(alongsideTransition: {
      (UIViewControllerTransitionCoordinatorContext) in
      self.blurEffectView.alpha = 0
    }, completion: {
      (UIViewControllerTransitionCoordinatorContext) in
      self.blurEffectView.removeFromSuperview()
    })
  }

  override func containerViewWillLayoutSubviews() {
    super.containerViewWillLayoutSubviews()
    presentedView!.roundCorners([.topLeft, .topRight], radius: 28)
  }

  override func containerViewDidLayoutSubviews() {
    super.containerViewDidLayoutSubviews()
    presentedView?.frame = frameOfPresentedViewInContainerView
    blurEffectView.frame = containerView!.bounds
  }

  @objc func dismissController() {
    presentedViewController.dismiss(animated: true, completion: nil)
  }

}

extension UIView {
  func roundCorners(_ corners: UIRectCorner, radius: CGFloat) {
    let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners,
                            cornerRadii: CGSize(width: radius, height: radius)
    )
    let mask = CAShapeLayer()
    mask.path = path.cgPath
    layer.mask = mask
  }
}
