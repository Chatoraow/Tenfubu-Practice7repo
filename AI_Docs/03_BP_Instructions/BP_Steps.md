# Blueprint セットアップ手順: Player Character & Enhanced Input

実装した C++ クラスをエディタ上で有効化し、操作可能にするための手順です。

## 1. 入力アセット（Enhanced Input）の作成

1.  **Input Action (IA) の作成**:
    - `IA_Move`: Value Type を `Axis2D` に設定。
    - `IA_Attack`: Value Type を `Digital (bool)` に設定。
2.  **Input Mapping Context (IMC) の作成**:
    - `IMC_Default` を作成。
    - `IA_Move` を追加し、W/A/S/D キーを割り当てます（Modifiers に `Swizzle Input Axis` を適宜追加）。
    - `IA_Attack` を追加し、左クリック（Left Mouse Button）を割り当てます。

## 2. データアセットの作成と設定

1.  コンテンツブラウザで右クリック > Miscellaneous > **Data Asset** を選択。
2.  クラスに `TenkaInputConfig` を指定し、名前を `DA_InputConfig` とします。
3.  `DA_InputConfig` を開き、作成した `IMC_Default` と `IA_Move`, `IA_Attack` をそれぞれのスロットに割り当てます。

## 3. キャラクター Blueprint の作成

1.  `ATenkaPlayerCharacter` を親クラスとして Blueprint クラスを作成し、`BP_PlayerCharacter` と名付けます。
2.  **メッシュの設定**: `SkeletalMesh` コンポーネントに任意のキャラクターモデル（UE5マネキン等）をセットし、位置と回転を調整します。
3.  **入力設定**: 詳細パネル（Details）の `InputConfig` プロパティに、先ほど作成した `DA_InputConfig` をセットします。

## 4. ワールド設定の更新

1.  使用している **GameMode** を開き、`Default Pawn Class` を `BP_PlayerCharacter` に変更します。
2.  プレイ（PIE）を開始し、以下の動作を確認してください：
    -   WASD での移動。
    -   マウスカーソルの方向にキャラクターが回転すること。
    -   クリック時に Output Log に `[Tenka] Player Attack Triggered!` と表示されること。

---
> [!TIP]
> カメラ（FollowCamera）の角度や距離は、C++ のコンストラクタでデフォルト値（角度 -60度、距離 1200）を設定していますが、Blueprint の `CameraBoom` コンポーネントからも自由に調整可能です。
