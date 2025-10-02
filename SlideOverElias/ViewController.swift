//
//  ViewController.swift
//  SlideOverElias
//
//  Created by Elias Ferreira on 12/12/20.
//

import UIKit

class ViewController: UIViewController {

  override func viewDidLoad() {
    super.viewDidLoad()
    // Do any additional setup after loading the view.
  }

  func showMiracle() {
    let slideVC = OverlayView()
    let navigation = UINavigationController(rootViewController: slideVC)
    navigation.modalPresentationStyle = .custom
    navigation.transitioningDelegate = self
    self.present(navigation, animated: true, completion: nil)
  }

  @IBAction func onButton(_ sender: Any) {
    showMiracle()
  }

}

extension ViewController: UIViewControllerTransitioningDelegate {
  func presentationController(forPresented presented: UIViewController, presenting: UIViewController?, source: UIViewController) -> UIPresentationController? {
    PresentationController(presentedViewController: presented, presenting: presenting)
  }
}

