# Loaded by the stub in $PROFILE (see install.ps1). $PSScriptRoot = repo folder.

oh-my-posh init pwsh --config "$PSScriptRoot\themes\amro.omp.json" | Invoke-Expression

Import-Module PSReadLine
Import-Module -Name Terminal-Icons

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows

# Colors
Set-PSReadLineOption -Colors @{
    Command                = '#808080'
    Parameter              = '#808080'
    Operator               = '#808080'
    Variable               = '#0087AF'
    String                 = '#87AF87'
    Number                 = '#D7AF87'
    Type                   = '#87AF87'
    Comment                = '#5F8700'
    Keyword                = '#5FD7FF'
    Error                  = '#FF0000'
    InlinePrediction       = '#5F5F5F'
    ListPrediction         = '#5FD7FF'
    ListPredictionSelected = '#005F5F'
}

# Keybindings
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
Set-PSReadLineKeyHandler -Key Ctrl+w -Function BackwardDeleteWord
Set-PSReadLineKeyHandler -Key Ctrl+LeftArrow -Function BackwardWord
Set-PSReadLineKeyHandler -Key Ctrl+RightArrow -Function ForwardWord
Set-PSReadLineKeyHandler -Key F2 -Function SwitchPredictionView

# Aliases
function gs { git status }

# Built-in alias 'gc' (Get-Content) wins over functions, so remove it first.
Remove-Item Alias:gc -Force -ErrorAction SilentlyContinue
function gc { git commit -m "$args" }

function dev { npm run dev }

$formattedData = (Get-Date).ToString("dd/MM/yyyy @ h:mm-tt", [cultureinfo] 'en-US')
Write-Host "Today's is $formattedData" -ForegroundColor DarkRed
Write-Host ""
