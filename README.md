# ModernCollectionView

[中文说明](README_zh.md)

A UIKit + SwiftUI compositional layout demo that randomizes multiple shapes (square, circle, triangle, diamond) to showcase diffable data sources, type erasure, and `UIHostingConfiguration`.

## Highlights
- SwiftUI inside UIKit cells via `UIHostingConfiguration`, minimizing custom cell boilerplate.
- Diffable data source: `ShapeItemStore` wraps snapshot creation/mutations; `ShapeCollectionViewController` manages layout and interactions.
- Shape randomization: Add / Shuffle / Reset; tapping shapes (or square sub-items) randomizes size, color, and rotation.
- Extensible models: `ShapeRenderable` + `AnyShapeRenderable` hide associated types; add new shapes by implementing render/random logic.

## Build & Run
1) Open `ModernCollectionView.xcodeproj`
2) Select `ModernCollectionView` target, simulator or device
3) Run `⌘R`

> Target: iOS 17+ (`UIHostingConfiguration` and compositional layout required). For lower OS versions, replace with custom `UIContentConfiguration` or a custom layout approach.

## Architecture at a Glance
- Entry: `ModernCollectionViewApp.swift` wraps the UIKit controller in a SwiftUI `View`.
- Controller: `ShapeCollectionViewController` handles layout, navigation menu, and the diffable data source.
- Data & models: `ShapeItemStore` keeps render items; `ShapeFactory` seeds/randomizes data; `ShapeColor` and `ShapeKind` define palette and types.
- Protocols & type erasure: `ShapeRenderable` shapes the contract; `AnyShapeRenderable` hides associated types for diffable data source compatibility.
- View layer: per-shape Models/Views/Cells folders; each shape has a SwiftUI view and a minimal placeholder cell.
- Layout: single-column vertical compositional layout with estimated height sizing.

## Interaction
- **Add**: append a random shape.
- **Shuffle**: reorder existing shapes randomly.
- **Reset**: regenerate a batch of shapes.
- Tap shapes (or square sub-items) to randomize size/color/rotation.

## Project Structure
- `ModernCollectionViewApp.swift`: app entry
- `ShapeCollectionView.swift`: SwiftUI container
- `ShapeCollectionViewController.swift`: main controller, layout, data source
- `Model/`: shapes, factory, colors, type erasure
- `Protocols/`: shape contracts and configs
- `Views/`: SwiftUI views and cells by shape
- `Extensions/`: UI helpers
- `Sections/`: diffable section identifiers

## Extension Tips
- Add a new shape: implement `ShapeRenderable` (model + `makeContentConfiguration` + `dequeueCell`), register it in `ShapeFactory.random(id:)`, and provide a SwiftUI view plus cell.
- Adjust layout: tweak `ShapeCollectionViewController.sectionLayout(environment:)` for grids, horizontal scrolling, etc.

## Known Notes
- `resetData()` creates new content but reuses the same ids; to refresh UI, trigger reload/reconfigure in the snapshot or change the hash/equality strategy.
