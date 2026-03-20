# Specification: Player Character Base & Input System

## 1. 機能概要 (Overview)
Mass Entity のヒット判定を検証し、ローグライトアクションの基礎となるプレイヤーキャラクターを実装します。本仕様では、移動操作、アイソメトリック視点、および Mass サブシステムへの攻撃命令（Hit Request）のブリッジを定義します。

## 2. クラス構成と責任範囲 (Class Architecture)

### 主要クラス
- **`ATenkaPlayerCharacter` (ACharacter継承)**
    - **責任**: プレイヤーの移動、カメラ制御、入力アクションのバインド。
- **`UInputConfigData` (UDataAsset継承)**
    - **責任**: `UInputAction` アセット（Move, Attack等）と `InputMappingContext` の参照保持。

### コンポーネント構成
- **Spring Arm / Camera**: クォータービュー（アイソメトリック）視点を維持。
- **Enhanced Input Component**: 入力信号をアクション関数に紐付け。

## 3. C++とBlueprintの境界線 (Implementation Boundary)

### C++側で実装するもの
- **Enhanced Input のセットアップ**: `SetupPlayerInputComponent` でのバインド。
- **移動 / 攻撃ロジック**: 
    - `Move`: `AddMovementInput` の実行。
    - `Attack`: **`UTenkaHitSubsystem` へ `FTenkaHitRequest`（球体/扇形）を登録。** これにより物理コリジョンではなく、Mass 側でヒット判定が行われる。
- **カメラの基本制御**: マウスカーソルの位置に応じたキャラクターの回転。

### BP側に公開・委譲するもの
- アセットの割り当て（メッシュ、入力アセット）。
- アニメーションの制御（Attack入力時のモンタージュ再生等）。
- 攻撃時のビジュアルエフェクト（ヒットストップ、パーティクル、SE）。

## 4. ワークエージェントへの特記事項 (Notes for Work Agent)
- キャラクターの向きはマウスカーソルの位置（World Location）を向くように `SetActorRotation` を実装してください。
- `Attack` 関数内で `UTenkaHitSubsystem` を取得し、プレイヤーの正面に判定が出るように `FTenkaHitRequest` を作成してください。
- 5.7 の `MegaLights` を活用するため、攻撃時のライトエフェクトは動的な `PointLight` を短時間スポーンさせる構成を検討してください。
