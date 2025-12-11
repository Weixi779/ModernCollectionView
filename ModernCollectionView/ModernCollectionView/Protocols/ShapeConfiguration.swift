//
//  ShapeConfiguration.swift
//  ModernCollectionView
//
//  Created by 孙世伟 on 2025/12/11.
//

import Foundation
import SwiftUI
import UIKit

protocol ShapeConfiguration: UIContentConfiguration {}

typealias ShapeConfig = any ShapeConfiguration

extension UIHostingConfiguration: ShapeConfiguration where Content: View {}
