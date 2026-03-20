---
trigger: always_on
---

# Context Management (コンテキスト圧迫回避)
- プロジェクトルートの `.aiignore` を厳格に遵守すること。
- Content, Saved, Intermediate, Binaries などのバイナリや自動生成フォルダは絶対に読み込まない。

# UE5 Development Rules
- BPバイナリ（.uasset）の直接編集は絶対に行わない。
- ロジックはC++（Sourceフォルダ）に実装し、BPには手動設定用の手順をテキストで提示すること。

# Git Workflow
- C++の実装作業を行う際は、必ず `main` から `feature/ai-[機能名]` ブランチを切って作業すること。
- 直接 `main` ブランチにコミットしないこと。