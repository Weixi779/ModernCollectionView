# ModernCollectionView

[English README](README.md)

演示 UIKit + SwiftUI 组合式布局的 CollectionView 小应用，随机生成并点击随机化多种形状（方形、圆形、三角形、菱形），展示 diffable data source、type erasure 与 `UIHostingConfiguration` 的用法。

## 功能亮点
- SwiftUI 视图嵌入 UIKit Cell：用 `UIHostingConfiguration` 渲染 SwiftUI 形状，降低自定义 Cell 复杂度。
- Diffable Data Source：`ShapeItemStore` 封装 snapshot 生成与增删改，`ShapeCollectionViewController` 负责布局与交互。
- 形状随机化：支持 Add / Shuffle / Reset，点击形状或子元素也会随机大小、颜色、旋转。
- 可扩展的形状模型：`ShapeRenderable` 协议 + `AnyShapeRenderable` 类型擦除，新增形状仅需实现渲染与随机逻辑。

## 开发与运行
1) 打开 `ModernCollectionView.xcodeproj`
2) 选择 `ModernCollectionView` target（模拟器或真机）
3) 运行 `⌘R`

> 目标平台：iOS 17+（依赖 `UIHostingConfiguration` 和 Compositional Layout）。如需更低版本请替换为自定义 `UIContentConfiguration` 或自定义布局。

## 架构速览
- 入口：`ModernCollectionViewApp.swift` 使用 SwiftUI `View` 包装 UIKit 控制器。
- 控制器：`ShapeCollectionViewController` 负责布局、导航菜单与 diffable 数据源。
- 数据与模型：`ShapeItemStore` 维护渲染项；`ShapeFactory` 生成初始/随机数据；`ShapeColor`、`ShapeKind` 定义颜色与枚举。
- 协议与类型擦除：`ShapeRenderable` 约束形状模型；`AnyShapeRenderable` 隐藏关联类型，方便 diffable 使用。
- 视图层：按形状分类的 Models/Views/Cells 目录，每个形状都有 SwiftUI 视图与最小化的占位 Cell。
- 布局：单列纵向 Compositional Layout，估算高度以适配不同形状尺寸。

## 交互说明
- **Add**：追加一个随机形状。
- **Shuffle**：随机重排现有形状。
- **Reset**：重新生成一批形状。
- 点击形状（或方形子元素）会随机变换其尺寸/颜色/旋转。

## 目录结构
- `ModernCollectionViewApp.swift`：App 入口
- `ShapeCollectionView.swift`：SwiftUI 容器
- `ShapeCollectionViewController.swift`：主控制器、布局和数据源
- `Model/`：形状模型、工厂、颜色、类型擦除
- `Protocols/`：形状协议族与配置定义
- `Views/`：按形状分类的 SwiftUI 视图与 Cell
- `Extensions/`：UI 辅助扩展
- `Sections/`：Diffable section 标识

## 扩展指南
- 新增形状：实现 `ShapeRenderable`（模型 + `makeContentConfiguration` + `dequeueCell`），在 `ShapeFactory.random(id:)` 注册，并提供对应的 SwiftUI 视图和 Cell。
- 调整布局：修改 `ShapeCollectionViewController.sectionLayout(environment:)`，可替换为网格或横向滚动。

## 已知注意点
- `resetData()` 会生成新内容但沿用相同 id，如需刷新 UI，应在 snapshot 中触发 reload/reconfigure，或调整 Hash/Equatable 策略。
