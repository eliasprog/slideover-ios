//
//  OverlayView.swift
//  SlideOverElias
//
//  Created by Elias Ferreira on 12/12/20.
//

import UIKit

class OverlayView: UIViewController {

  var hasSetPointOrigin = false
  var pointOrigin: CGPoint?

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .cyan
    let panGesture = UIPanGestureRecognizer(target: self, action: #selector(panGestureRecognizerAction))
    navigationController?.view.addGestureRecognizer(panGesture)
  }

  @IBAction func buttonAction(_ sender: Any) {
    dismiss(animated: true, completion: nil)
  }

  override func viewDidLayoutSubviews() {
    if !hasSetPointOrigin {
      hasSetPointOrigin = true
      pointOrigin = self.navigationController?.view.frame.origin
    }
  }

  @objc func panGestureRecognizerAction(sender: UIPanGestureRecognizer) {
    let translation = sender.translation(in: view)

    // not allowing the user to drag the view upaward.
    guard translation.y >= 0 else { return }

    // setting x as 0 because we don't want user to move the frame side ways! only want straight up and down.
    self.navigationController?.view.frame.origin = CGPoint(x: 0, y: pointOrigin!.y + translation.y)

    if sender.state == .ended {
      let dragVelocity = sender.velocity(in: view)
      if dragVelocity.y >= 1300 {
        dismiss(animated: true, completion: nil)
      } else {
        // set back to original position
        UIView.animate(withDuration: 0.3) {
          self.navigationController?.view.frame.origin = self.pointOrigin ?? CGPoint(x: 0, y: 400)

        }
      }
    }
  }
}
