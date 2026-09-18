
$Script:PDQClient = $null

$classes = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'Classes') -Filter *.ps1 | Sort-Object Name)

foreach ($file in $classes) {
    . $file.FullName
}

$private = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'Private') -Filter *.ps1 -ErrorAction SilentlyContinue)
$public  = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'Public')  -Filter *.ps1)


foreach ($file in @($private + $public)) {
    try {
        . $file.FullName
    }
    catch {
        throw "Failed to load $($file.FullName): $_"
    }
}

Export-ModuleMember -Function $public.BaseName -Alias *
