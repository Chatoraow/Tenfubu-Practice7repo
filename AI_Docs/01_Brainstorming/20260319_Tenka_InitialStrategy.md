# Tenka Initial Strategy

## 現状の課題
Mass Entity を使用した AI 群へのヒット判定は、標準的な Physics Collision では負荷が高すぎる。

## 提案
- **Subsystem-Request Pattern**: プレイヤーの攻撃を専用の Subsystem (UTenkaHitSubsystem) に登録。
- **Grid-based Spatial Partitioning**: Mass Processor 内でグリッド検索を行い、効率的に衝突判定を行う。
- **Data-oriented Design**: Health や Knockback を Mass Fragment として保持。
