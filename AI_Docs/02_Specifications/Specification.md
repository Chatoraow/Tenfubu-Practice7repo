# Player Character & Enhanced Input Specification

## Goal
UE5.7の Enhanced Input を使用して、アイソメトリック視点での移動と攻撃、およびマウスカーソル方向への回転を実装する。

## C++ Classes
- **ATenkaPlayerCharacter** (ACharacter): プレイヤーキャラクターのベースクラス。
  - `USpringArmComponent` / `UCameraComponent` によるカメラ設定。
  - `EnhancedInputComponent` による入力バインド。
- **UTenkaInputConfig** (UDataAsset): `UInputAction` と `UInputMappingContext` の参照を保持する。

## Inputs
- **IA_Move**: WASD（Vector2D）
- **IA_Look**: マウス移動（実際は Tick でマウス位置への回転を処理）
- **IA_Attack**: 左クリック（Triggered で C++ 関数を呼び出し）

## Properties
- `UTenkaInputConfig* InputConfig` (EditAnywhere, Category="Input")
- `float RotationSpeed`: キャラクターの回転速度。

## Functions
- `void Move(const FInputActionValue& Value)`
- `void Attack()`: 攻撃トリガー。現在はログ出力のみだが、将来的に Mass Hit Subsystem へリクエストを送る。
- `void UpdateRotationToCursor()`: Tick で実行される回転処理。
