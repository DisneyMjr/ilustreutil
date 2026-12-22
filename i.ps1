param (
    [string]$Config,
    [string]$Preset,
    [switch]$Offline
)

$ilustreParameters = @{} + $PSBoundParameters
$ilustreScriptPath = [IO.Path]::GetTempFileName()

try {
    Invoke-WebRequest -Uri 'https://github.com/DisneyMjr/ilustreutil/releases/latest/download/ilustreutil.ps1' -UseBasicParsing -OutFile $ilustreScriptPath -ErrorAction Stop
    $ilustreSource = [IO.File]::ReadAllText($ilustreScriptPath, [Text.UTF8Encoding]::new($false, $true))
    if ([string]::IsNullOrWhiteSpace($ilustreSource)) {
        throw 'O download do IlustreUtil retornou um arquivo vazio.'
    }
    & ([scriptblock]::Create($ilustreSource)) @ilustreParameters
} finally {
    Remove-Item -LiteralPath $ilustreScriptPath -Force -ErrorAction SilentlyContinue
}
