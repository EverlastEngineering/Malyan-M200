$ErrorActionPreference = 'Stop'

$webUiDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$templatePath = Join-Path $webUiDirectory 'webui.template.html'
$outputPath = Join-Path $webUiDirectory 'webui.html'

$html = [System.IO.File]::ReadAllText($templatePath)
$meshCss = [System.IO.File]::ReadAllText((Join-Path $webUiDirectory 'source\webui-mesh.css'))
$meshScript = [System.IO.File]::ReadAllText((Join-Path $webUiDirectory 'source\webui-mesh.js'))

$meshCss = [regex]::Replace($meshCss, '(?m)[ \t]+(?=\r?$)', '')
$meshScript = [regex]::Replace($meshScript, '(?m)[ \t]+(?=\r?$)', '')

foreach ($placeholder in @('<!-- INLINE_WEBUI_MESH_CSS -->', '<!-- INLINE_WEBUI_MESH_JS -->')) {
    if (-not $html.Contains($placeholder)) {
        throw "Template is missing required placeholder: $placeholder"
    }
}

if ($meshCss -match '(?i)</style' -or $meshScript -match '(?i)</script') {
    throw 'An asset contains an HTML closing tag that cannot be safely embedded.'
}

$html = $html.Replace('<!-- INLINE_WEBUI_MESH_CSS -->', "<style>`r`n$meshCss`r`n</style>")
$html = $html.Replace('<!-- INLINE_WEBUI_MESH_JS -->', "<script type=`"text/javascript`">`r`n$meshScript`r`n</script>")

if ($html.Contains('INLINE_WEBUI_')) {
    throw 'One or more Web UI asset placeholders were not replaced.'
}

[System.IO.File]::WriteAllText($outputPath, $html, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "Generated $outputPath"
