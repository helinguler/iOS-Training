//
//  SceneCoordinator.swift
//  pomodoro
//
//  Created by Helin Güler on 20.05.2025.
//

import SceneKit
import UIKit

class SceneCoordinator: NSObject {
    var hexParts: [SCNNode] = []
    private var revealedSoFar = Set<Int>()  // hangi parçalar açıldı?

    lazy var panGestureRecognizer: UIPanGestureRecognizer = {
        UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
    }()

    lazy var pinchGestureRecognizer: UIPinchGestureRecognizer = {
        UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
    }()

    // Sadece ilk kez açılacak parçayı görünür yap
      func revealPart(at index: Int) {
          print("🧩 revealPart çağrıldı: \(index)")
             guard index < hexParts.count else {
                 print("❌ revealPart: index geçersiz (\(index))")
                 return
             }
             guard !revealedSoFar.contains(index) else {
                 print("ℹ️ revealPart: \(index) zaten açık")
                 return
             }

             let part = hexParts[index]
             part.isHidden = false
             part.scale = SCNVector3(0.01, 0.01, 0.01)
             part.runAction(SCNAction.scale(to: 1.0, duration: 0.3))
             revealedSoFar.insert(index)
             print("✅ Hex \(index) başarıyla açıldı.")
      }

    // 🔄 Pan hareketi → sahneyi döndür
    @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard let sceneView = gesture.view as? SCNView,
              let rootNode = sceneView.scene?.rootNode else { return }

        let translation = gesture.translation(in: gesture.view)
        let angle = Float(translation.x) * 0.01
        rootNode.eulerAngles.y -= angle
        gesture.setTranslation(.zero, in: gesture.view)
    }

    // 🔍 Pinch hareketi → zoom
    @objc func handlePinch(_ gesture: UIPinchGestureRecognizer) {
        guard let sceneView = gesture.view as? SCNView,
              let cameraNode = sceneView.pointOfView else { return }

        let scale = Float(gesture.scale)
        let newZ = cameraNode.position.z / scale
        cameraNode.position.z = newZ
        gesture.scale = 1.0
    }
}
