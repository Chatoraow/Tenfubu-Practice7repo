# Setup-AntigravityEnv.ps1
# Antigravity × UE5 マルチエージェント開発環境の自動構築スクリプト

# 対象プロジェクトのルートパス
$ProjectPath = "C:\Users\Admin\Documents\NewProjects\Tenfubu-Practice7"

Write-Host "Antigravity環境のセットアップを開始します..." -ForegroundColor Cyan
Write-Host "対象プロジェクト: $ProjectPath"

# 1. プロジェクトフォルダが存在するか確認
if (-Not (Test-Path $ProjectPath)) {
    Write-Host "エラー: 指定されたプロジェクトフォルダが見つかりません。" -ForegroundColor Red
    Write-Host "UE5プロジェクトが作成されているか確認してください。"
    Pause
    Exit
}

# 2. AI用のドキュメント階層（インターフェース）を作成
$AiDocsPath = Join-Path $ProjectPath "AI_Docs"
$DirsToCreate = @(
    (Join-Path $AiDocsPath "01_Brainstorming"),
    (Join-Path $AiDocsPath "02_Specifications"),
    (Join-Path $AiDocsPath "03_BP_Instructions")
)

foreach ($dir in $DirsToCreate) {
    if (-Not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
        Write-Host "フォルダを作成しました: $dir" -ForegroundColor Green
    }
    else {
        Write-Host "フォルダは既に存在します: $dir" -ForegroundColor Yellow
    }
}

# 3. 最強の門番「.aiignore」を作成
$AiIgnorePath = Join-Path $ProjectPath ".aiignore"
$AiIgnoreContent = @"
# .aiignore (Antigravity用 コンテキスト除外リスト)

# UE5 Binary & Cache (絶対に見せない)
Content/
Saved/
Intermediate/
Binaries/
DerivedDataCache/
Build/

# Visual Studio / IDE (不要なノイズ)
.vs/
.idea/
.vscode/
*.sln
*.suo
*.xcworkspace
*.xcodeproj

# その他不要なログやアセット
*.log
*.dmp
*.uasset
*.umap
"@

# UTF-8（BOMなし）で保存して文字化けを防止
[System.IO.File]::WriteAllText($AiIgnorePath, $AiIgnoreContent, (New-Object System.Text.UTF8Encoding($False)))
Write-Host ".aiignore ファイルを作成/更新しました: $AiIgnorePath" -ForegroundColor Green

Write-Host "----------------------------------------"
Write-Host "セットアップが完了しました！" -ForegroundColor Cyan
Write-Host "これでAntigravityが安全に稼働する基盤が整いました。"
Pause