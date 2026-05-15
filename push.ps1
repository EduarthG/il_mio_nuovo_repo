# Script per commit e push rapido

# Verifica se Git è nel PATH, altrimenti usa il percorso noto
$gitPath = "git"
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    $knownPath = "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe"
    if (Test-Path $knownPath) {
        $gitPath = $knownPath
    } else {
        Write-Error "Git non trovato. Per favore installa Git o aggiungilo al PATH."
        exit 1
    }
}

# Prendi il messaggio di commit dagli argomenti o chiedilo
$message = $args -join " "
if (-not $message) {
    $message = Read-Host "Inserisci il messaggio di commit"
}

if (-not $message) {
    Write-Warning "Messaggio di commit vuoto. Annullamento."
    exit 1
}

# Esegui i comandi Git
Write-Host "Aggiunta modifiche..." -ForegroundColor Cyan
& $gitPath add .

Write-Host "Commit in corso..." -ForegroundColor Cyan
& $gitPath commit -m "$message"

# Ottieni il nome del branch corrente
$branch = & $gitPath rev-parse --abbrev-ref HEAD

Write-Host "Push sul branch $branch..." -ForegroundColor Cyan
& $gitPath push origin $branch

Write-Host "Completato con successo!" -ForegroundColor Green
