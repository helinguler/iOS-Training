//
//  SceneKitView.swift
//  pomodoro
//
//  Created by Helin Güler on 20.05.2025.
//

import SwiftUI
import SceneKit

struct SceneKitView: UIViewRepresentable {
    @Binding var revealedCount: Int  // dışarıdan kontrol

    func makeUIView(context: Context) -> SCNView {
        let scnView = SCNView()
        scnView.backgroundColor = .white

        guard let scene = SCNScene(named: "HexMap.scn") else {
            print("❌ HexMap.scn yüklenemedi.")
            return scnView
        }
        scnView.scene = scene

        // Kamera
        let cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        cameraNode.position = SCNVector3(x: 0, y: 5, z: 15)
        //cameraNode.look(at: SCNVector3(x: 1.5, y: 0, z: 1.5))
        cameraNode.look(at: SCNVector3(0, 0, 0))
        scene.rootNode.addChildNode(cameraNode)

        // Işık
        let lightNode = SCNNode()
        lightNode.light = SCNLight()
        lightNode.light?.type = .omni
        lightNode.position = SCNVector3(x: 0, y: 10, z: 10)
        lightNode.light?.intensity = 1000
        scene.rootNode.addChildNode(lightNode)

        context.coordinator.hexParts = (0..<3).compactMap {i in
            let node = scene.rootNode.childNode(withName: "hex_\(i)", recursively: true)
            print("🎯 hex_\(i): \(node != nil ? "bulundu" : "yok")")
            return node
        }

        // Başta sadece hex_0 açık
        for (i, node) in context.coordinator.hexParts.enumerated() {
            node.isHidden = i > 0
        }

        scnView.addGestureRecognizer(context.coordinator.panGestureRecognizer)
        scnView.addGestureRecognizer(context.coordinator.pinchGestureRecognizer)

        return scnView
    }

    func updateUIView(_ scnView: SCNView, context: Context) {
        // revealedCount 0 ise sadece hex_0 açık olmalı, diğerlerine dokunma
        guard revealedCount > 0 else { return }

        // revealedCount arttıysa yeni parça aç
        context.coordinator.revealPart(at: revealedCount)
    }

    func makeCoordinator() -> SceneCoordinator {
        return SceneCoordinator()
    }
}

