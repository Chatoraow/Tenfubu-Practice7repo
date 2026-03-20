# Blueprint Setup Steps for Player Character

## 1. Input Assets の作成
1. コンテンツブラウザで右クリック > Input > **Input Action** を作成。
   - `IA_Move` (Value Type: Axis2D)
   - `IA_Attack` (Value Type: Digital)
2. 右クリック > Input > **Input Mapping Context** を作成 (`IMC_Default`)。
   - `IA_Move` を追加し、W/A/S/D キーをマッピング（Modifiers: Swizzle, Negateを適切に設定）。
   - `IA_Attack` を追加し、Left Mouse Button を設定。

## 2. Input Config Data Asset の作成
1. 右クリック > Miscellaneous > **Data Asset** を選択。
2. 親クラスに `TenkaInputConfig` を指定し、名前を `DA_InputConfig` とします。
3. `DA_InputConfig` を開き、`DefaultMappingContext` に `IMC_Default` を、各 Action プロパティに対応する IA をセットします。

## 3. PlayerCharacter Blueprint の作成
1. 右クリック > Blueprint Class > 親クラスに `TenkaPlayerCharacter` を選択し、`BP_PlayerCharacter` を作成。
2. **メッシュの設定**: `SkeletalMesh` コンポーネントに任意のモデルをセット。
3. **入力設定**: 詳細パネルで `InputConfig` に `DA_InputConfig` をセット。

## 4. GameMode の作成と設定
1. 右クリック > Blueprint Class > `GameModeBase` を親として `BP_TenkaGameMode` を作成。
2. `BP_TenkaGameMode` を開き、**Default Pawn Class** に `BP_PlayerCharacter` を設定。

## 5. プロジェクト設定の更新
1. Settings > **Project Settings** > Maps & Modes を開く。
2. **Default GameMode** に `BP_TenkaGameMode` をセット。
